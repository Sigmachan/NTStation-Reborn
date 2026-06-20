// NTStation: pocket harmonica, reimplemented for Baystation from TauCetiClassic.
/obj/item/device/harmonica
	name = "harmonica"
	desc = "Much blues. So amaze. Wow."
	icon = 'icons/obj/harmonica.dmi'
	icon_state = "harmonica"
	item_state = "harmonica"
	force = 5
	throwforce = 3
	w_class = ITEM_SIZE_TINY
	var/cooldown = 7 SECONDS
	var/last_played = 0

/obj/item/device/harmonica/attack_self(mob/user)
	play_tune(user)

/obj/item/device/harmonica/proc/play_tune(mob/living/user)
	if(last_played > world.time)
		to_chat(user, SPAN_WARNING("You need to catch your breath before playing \the [src] again."))
		return
	last_played = world.time + cooldown
	var/static/list/tunes = list(
		'sound/musical_instruments/harmonica/fharp1.ogg',
		'sound/musical_instruments/harmonica/fharp2.ogg',
		'sound/musical_instruments/harmonica/fharp3.ogg',
		'sound/musical_instruments/harmonica/fharp4.ogg',
		'sound/musical_instruments/harmonica/fharp5.ogg',
		'sound/musical_instruments/harmonica/fharp6.ogg',
		'sound/musical_instruments/harmonica/fharp7.ogg',
		'sound/musical_instruments/harmonica/fharp8.ogg'
	)
	var/static/list/moods = list("a bluesy", "a warm", "a delightful", "a chilling", "an upbeat")
	playsound(src, pick(tunes), 50, FALSE)
	user.visible_message(
		SPAN_NOTICE("[user] plays [pick(moods)] tune on \the [src]!"),
		SPAN_NOTICE("You play [pick(moods)] tune on \the [src].")
	)

/obj/random_multi/single_item/harmonica
	name = "harmonica spawnpoint"
	id = "harmonica"
	item_path = /obj/item/device/harmonica
