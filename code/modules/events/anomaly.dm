// NTStation: anomaly event - spawns a random space anomaly somewhere on the station.
/datum/event/anomaly
	announceWhen = 1

/datum/event/anomaly/announce()
	command_announcement.Announce(
		"Anomalous energy readings have been detected aboard the [location_name()]. Locate and neutralize the source before it spreads.",
		"[location_name()] Sensor Array",
		new_sound = 'sound/AI/granomalies.ogg'
	)

/datum/event/anomaly/start()
	var/static/list/anomaly_types = list(
		/obj/effect/anomaly/grav,
		/obj/effect/anomaly/flux,
		/obj/effect/anomaly/bluespace,
		/obj/effect/anomaly/pyro,
		/obj/effect/anomaly/vortex
	)
	var/turf/T = pick_subarea_turf(/area, list(
		GLOBAL_PROC_REF(is_station_turf),
		GLOBAL_PROC_REF(not_turf_contains_dense_objects)
	))
	if(!T)
		log_and_message_admins("Anomaly event failed to find a viable turf.", user = null)
		return
	var/atype = pick(anomaly_types)
	new atype(T)
	log_and_message_admins("Anomaly ([atype]) spawned in \the [get_area(T)]", user = null, location = T)
