// NTStation: space anomalies, ported from the 2014 fork (Bay lineage) to modern Baystation.
// A spawned anomaly drifts, applies its effect on a timer, and dissipates after its lifespan.
/obj/effect/anomaly
	name = "anomaly"
	desc = "A mysterious anomaly, seen commonly only in the region of space the station orbits..."
	icon = 'icons/effects/effects.dmi'
	icon_state = "shield2"
	density = FALSE
	anchored = FALSE
	unacidable = TRUE
	var/lifespan = 5 MINUTES
	var/death_time = 0
	var/effect_interval = 1 SECOND
	var/last_effect = 0

/obj/effect/anomaly/Initialize(mapload, new_lifespan)
	. = ..()
	set_light(3, 2)
	if(new_lifespan)
		lifespan = new_lifespan
	death_time = world.time + lifespan
	START_PROCESSING(SSobj, src)

/obj/effect/anomaly/Destroy()
	STOP_PROCESSING(SSobj, src)
	. = ..()

/obj/effect/anomaly/Process()
	if(world.time >= death_time)
		anomalyNeutralize()
		return
	if(world.time >= last_effect + effect_interval)
		last_effect = world.time
		anomalyEffect()

/obj/effect/anomaly/proc/anomalyEffect()
	if(prob(50))
		step(src, pick(GLOB.alldirs))

/obj/effect/anomaly/proc/anomalyNeutralize()
	visible_message(SPAN_NOTICE("\The [src] dissipates into nothing."))
	qdel(src)

// --- Gravitational: drags loose objects and people toward it, flings whoever touches it. ---
/obj/effect/anomaly/grav
	name = "gravitational anomaly"
	icon_state = "shield2"
	density = TRUE
	var/boing = FALSE

/obj/effect/anomaly/grav/anomalyEffect()
	..()
	boing = TRUE
	for(var/atom/movable/A in orange(4, src))
		if(A == src || A.anchored)
			continue
		step_towards(A, src)

/obj/effect/anomaly/grav/Bumped(atom/movable/A)
	if(boing && isliving(A))
		var/mob/living/M = A
		if(!M.stat)
			M.Weaken(2)
			var/turf/target = get_edge_target_turf(M, get_dir(src, M))
			M.throw_at(target, 5, 1)
			boing = FALSE
	. = ..()

// --- Flux wave: periodic EMP bursts. ---
/obj/effect/anomaly/flux
	name = "flux wave anomaly"
	icon_state = "electricity"

/obj/effect/anomaly/flux/anomalyEffect()
	..()
	if(prob(25))
		empulse(src, 1, 2)

// --- Bluespace: teleports whoever bumps it. ---
/obj/effect/anomaly/bluespace
	name = "bluespace anomaly"
	icon_state = "blue_electricity_constant"
	density = TRUE

/obj/effect/anomaly/bluespace/Bumped(atom/movable/A)
	if(isliving(A))
		do_teleport(A, get_turf(A), 8)
	. = ..()

// --- Pyroclastic: ignites its tile. ---
/obj/effect/anomaly/pyro
	name = "pyroclastic anomaly"
	icon_state = "mustard"

/obj/effect/anomaly/pyro/anomalyEffect()
	..()
	var/turf/T = get_turf(src)
	if(istype(T, /turf/simulated))
		T.hotspot_expose(1000, 250)

// --- Vortex: drags loose things in, batters anchored ones. ---
/obj/effect/anomaly/vortex
	name = "vortex anomaly"
	desc = "That's a nice station you have there. It'd be a shame if something happened to it."
	icon_state = "bhole"

/obj/effect/anomaly/vortex/anomalyEffect()
	..()
	for(var/atom/movable/A in orange(3, src))
		if(A == src)
			continue
		if(A.anchored)
			if(prob(25))
				A.ex_act(2)
		else
			step_towards(A, src)
