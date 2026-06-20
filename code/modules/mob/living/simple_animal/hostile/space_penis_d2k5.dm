// Space penis hostile critter, reimplemented from d2k5's /obj/critter/penis onto Bay's simple_animal API.
// Sprite extracted from d2k5 belts.dmi ("cock").
/mob/living/simple_animal/hostile/space_penis
	name = "space penis"
	desc = "Well-known as the single most aggressive, dangerous and hungry thing in the universe."
	icon = 'icons/mob/simple_animal/d2k5_nt.dmi'
	icon_state = "penis"
	icon_living = "penis"
	icon_dead = "penis_dead"
	icon_gib = "penis_dead"

	faction = "space_penis"
	maxHealth = 76
	health = 76
	move_to_delay = 4

	attacktext = list("cockslapped")
	attack_sound = 'sound/weapons/genhit1.ogg'
	natural_weapon = /obj/item/natural_weapon/bite

	response_help = "prods the"
	response_disarm = "pushes aside the"
	response_harm = "hits the"

	ai_holder = /datum/ai_holder/simple_animal/melee
