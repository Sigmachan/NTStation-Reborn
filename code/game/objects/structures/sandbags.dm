// NTStation: sandbags cover structure, reimplemented for Baystation.
// Sprites taken from TauCetiClassic (icons/obj/fence.dmi).
/obj/structure/sandbags
	name = "sandbags"
	desc = "A stacked wall of sandbags. Solid cover from incoming fire."
	icon = 'icons/obj/sandbags.dmi'
	icon_state = "sandbags"
	anchored = TRUE
	density = TRUE
	atom_flags = ATOM_FLAG_NO_TEMP_CHANGE | ATOM_FLAG_CLIMBABLE
	layer = ABOVE_WINDOW_LAYER

/obj/structure/sandbags/Initialize()
	. = ..()
	set_max_health(80)

// Bullets and thrown objects fly over, like a barricade.
/obj/structure/sandbags/CanPass(atom/movable/mover, turf/target, height = 0, air_group = 0)
	if(air_group || (height == 0))
		return TRUE
	if(istype(mover) && mover.checkpass(PASS_FLAG_TABLE))
		return TRUE
	return FALSE

/obj/structure/sandbags/on_death()
	visible_message(SPAN_DANGER("\The [src] bursts apart, spilling sand everywhere!"))
	new /obj/item/stack/material/cloth(get_turf(src))
	qdel(src)

/obj/structure/sandbags/green
	icon_state = "sandbags_green"

// Construction: build from a stack of cloth.
/datum/stack_recipe/sandbags
	title = "sandbags"
	result_type = /obj/structure/sandbags
	req_amount = 4
	one_per_turf = TRUE
	on_floor = TRUE
	apply_material_name = 0

/material/cloth/generate_recipes(reinforce_material)
	. = ..()
	. += new /datum/stack_recipe/sandbags(src)
