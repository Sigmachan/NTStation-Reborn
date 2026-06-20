// NTStation: ballot box / voting urn, reimplemented for Baystation.
// Sprites taken from TauCetiClassic (icons/obj/bureaucracy.dmi).
/obj/structure/ballot_box
	name = "ballot box"
	desc = "A sturdy box for collecting ballots and votes. Drop your paper inside."
	icon = 'icons/obj/ballot_box.dmi'
	icon_state = "ballot_box"
	density = TRUE
	anchored = TRUE
	atom_flags = ATOM_FLAG_CLIMBABLE
	var/open = FALSE

/obj/structure/ballot_box/Initialize()
	. = ..()
	set_max_health(100)

// Paper and thrown objects fly over it.
/obj/structure/ballot_box/CanPass(atom/movable/mover, turf/target, height = 0, air_group = 0)
	if(air_group || (height == 0))
		return TRUE
	if(istype(mover) && mover.checkpass(PASS_FLAG_TABLE))
		return TRUE
	return FALSE

/obj/structure/ballot_box/use_tool(obj/item/tool, mob/living/user, list/click_params)
	// Drop a vote (paper or photo) in.
	if(istype(tool, /obj/item/paper) || istype(tool, /obj/item/photo))
		if(user.drop_from_inventory(tool, open ? loc : src))
			to_chat(user, SPAN_NOTICE("You drop \the [tool] into \the [src]."))
		return TRUE

	// Screwdriver: open/close. Opening spills the ballots out for counting.
	if(isScrewdriver(tool))
		open = !open
		if(open)
			icon_state = "ballot_box_open"
			for(var/obj/item/ballot in contents)
				ballot.dropInto(loc)
				ballot.pixel_x = rand(-6, 6)
				ballot.pixel_y = rand(-10, -4)
		else
			icon_state = "ballot_box"
		playsound(src, 'sound/items/Screwdriver.ogg', 50, 1)
		user.visible_message(
			SPAN_NOTICE("\The [user] [open ? "opens" : "closes"] \the [src]."),
			SPAN_NOTICE("You [open ? "open" : "close"] \the [src].")
		)
		return TRUE

	// Wrench: anchor it down.
	if(isWrench(tool))
		anchored = !anchored
		playsound(src, 'sound/items/Ratchet.ogg', 50, 1)
		to_chat(user, SPAN_NOTICE("You [anchored ? "secure" : "unsecure"] \the [src]."))
		return TRUE

	return ..()

/obj/structure/ballot_box/on_death()
	visible_message(SPAN_DANGER("\The [src] is smashed apart!"))
	for(var/obj/item/ballot in contents)
		ballot.dropInto(loc)
	new /obj/item/stack/material/wood(get_turf(src))
	qdel(src)

// Construction: build from wooden planks.
/datum/stack_recipe/ballot_box
	title = "ballot box"
	result_type = /obj/structure/ballot_box
	req_amount = 5
	one_per_turf = TRUE
	on_floor = TRUE
	apply_material_name = 0
