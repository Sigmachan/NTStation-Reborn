// NTStation: d2k5 voice synthesizer — plays securitron/sinistar voice barks.
/obj/item/device/voicebox
	name = "voice synthesizer"
	desc = "A battered little speaker box stamped with faded text: 'D2K5 SECURITRON VOCAL MODULE'. It hisses occasionally when nobody is touching it."
	icon = 'icons/obj/tools/megaphone.dmi'
	icon_state = "megaphone"
	item_state = "radio"
	w_class = ITEM_SIZE_SMALL
	var/cooldown = 3 SECONDS
	var/last_played = 0

/obj/item/device/voicebox/attack_self(mob/user)
	if(last_played > world.time)
		to_chat(user, SPAN_WARNING("The [src] crackles and spits static — it needs a moment to recharge."))
		return
	last_played = world.time + cooldown
	var/static/list/barks = list(
		'sound/voice/biamthelaw.ogg',
		'sound/voice/bjustice.ogg',
		'sound/voice/bfreeze.ogg',
		'sound/voice/bcreep.ogg',
		'sound/voice/bcriminal.ogg',
		'sound/voice/bsecureday.ogg',
		'sound/voice/bgod.ogg',
		'sound/voice/binsult.ogg',
		'sound/voice/bradio.ogg',
		'sound/voice/hiss1.ogg',
		'sound/voice/hiss2.ogg',
		'sound/voice/hiss3.ogg',
		'sound/voice/hiss4.ogg',
		'sound/voice/hiss5.ogg',
		'sound/voice/hiss6.ogg',
		'sound/voice/ihunger.ogg',
		'sound/voice/bewareilive.ogg',
		'sound/voice/runcoward.ogg',
		'sound/voice/sinistarscream.ogg',
		'sound/voice/nominal.ogg',
		'sound/voice/critdestr.ogg',
		'sound/voice/weapdestr.ogg',
		'sound/voice/imag_enh.ogg'
	)
	playsound(src, pick(barks), 50, FALSE)
	user.visible_message(
		SPAN_NOTICE("\The [src] in [user]'s hand crackles to life with an authoritative robotic voice!"),
		SPAN_NOTICE("You hold up \the [src] and it crackles to life.")
	)

/obj/random_multi/single_item/voicebox_d2k5
	name = "voice synthesizer spawnpoint"
	id = "voicebox_d2k5"
	item_path = /obj/item/device/voicebox
