// NTStation: coal-fired mangal, port from TauCetiClassic. Sprites from TauCeti objects.dmi.
/obj/structure/mangal
	name = "mangal"
	desc = "A makeshift grill assembled from sheet metal. Feed it coal, light it up, and cook."
	icon = 'icons/obj/mangal.dmi'
	icon_state = "mangal_empty"
	density = TRUE
	anchored = TRUE
	atom_flags = ATOM_FLAG_CLIMBABLE
	var/coal_amount = 0
	var/coal_max = 25
	var/lit = FALSE
	var/last_burn = 0
	var/burn_interval = 1 MINUTE

/obj/structure/mangal/Initialize()
	. = ..()
	set_max_health(50)

/obj/structure/mangal/Destroy()
	STOP_PROCESSING(SSobj, src)
	. = ..()

/obj/structure/mangal/on_update_icon()
	if(!coal_amount)
		icon_state = "mangal_empty"
	else if(lit)
		icon_state = "mangal_lit"
	else
		icon_state = "mangal_coal"

/obj/structure/mangal/use_tool(obj/item/tool, mob/living/user, list/click_params)
	// Load coal.
	if(istype(tool, /obj/item/ore/coal))
		if(coal_amount >= coal_max)
			to_chat(user, SPAN_WARNING("\The [src] is packed full of coal."))
			return TRUE
		qdel(tool)
		coal_amount++
		to_chat(user, SPAN_NOTICE("You add some coal to \the [src]."))
		update_icon()
		return TRUE

	// Light it with any flame/heat source.
	if(tool.IsHeatSource() && coal_amount > 0 && !lit)
		ignite(user)
		return TRUE

	// Douse it with an open container of water.
	if(lit && tool.reagents && tool.reagents.remove_reagent(/datum/reagent/water, 5))
		user.visible_message(SPAN_NOTICE("\The [user] douses \the [src]."), SPAN_NOTICE("You douse \the [src]."))
		extinguish_fire()
		return TRUE

	// Wrench it apart.
	if(isWrench(tool))
		playsound(src, 'sound/items/Ratchet.ogg', 50, 1)
		dismantle()
		return TRUE

	return ..()

/obj/structure/mangal/proc/ignite(mob/user)
	if(lit || coal_amount <= 0)
		return
	lit = TRUE
	if(user)
		user.visible_message(SPAN_NOTICE("\The [user] lights \the [src]."), SPAN_NOTICE("You light \the [src]."))
	set_light(3, 2, "#e0913a")
	START_PROCESSING(SSobj, src)
	update_icon()

/obj/structure/mangal/proc/extinguish_fire()
	lit = FALSE
	set_light(0)
	STOP_PROCESSING(SSobj, src)
	update_icon()

/obj/structure/mangal/Process()
	if(!lit)
		STOP_PROCESSING(SSobj, src)
		return
	if(coal_amount <= 0)
		extinguish_fire()
		return
	var/turf/T = get_turf(src)
	if(istype(T, /turf/simulated))
		T.hotspot_expose(500, 5)
	if(world.time >= last_burn + burn_interval)
		last_burn = world.time
		coal_amount--
		if(coal_amount <= 0)
			extinguish_fire()

/obj/structure/mangal/on_death()
	dismantle()

/obj/structure/mangal/proc/dismantle()
	if(coal_amount > 0)
		for(var/i in 1 to min(coal_amount, 5))
			new /obj/item/ore/coal(get_turf(src))
	new /obj/item/stack/material/steel(get_turf(src), 3)
	qdel(src)

// Construction: assemble from steel.
/datum/stack_recipe/mangal
	title = "mangal"
	result_type = /obj/structure/mangal
	req_amount = 5
	one_per_turf = TRUE
	on_floor = TRUE
	apply_material_name = 0
