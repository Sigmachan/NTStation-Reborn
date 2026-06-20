/*
 * Anime/character jumpsuit costumes ported from d2k5.
 * Inventory sprites: icons/obj/clothing/obj_under_nt.dmi
 * Worn sprites:      icons/mob/onmob/onmob_under_nt.dmi
 *
 * nyu, kenshiro: no sprite data exists anywhere in d2k5 (spriteless/broken in source).
 * haruko: ported as a suit costume (Haruko's Vespa Gear) in costume_d2k5.dm using the
 *         haruko_vespasuit sprite that does exist in d2k5's suit sheet.
 */

/obj/item/clothing/under/anime
	icon = 'icons/obj/clothing/obj_under_nt.dmi'
	item_icons = list(
		slot_w_uniform_str = 'icons/mob/onmob/onmob_under_nt.dmi',
	)

// === Character costumes ===

/obj/item/clothing/under/anime/lucy
	name = "Lucy's Attire"
	desc = "Watch out for the Vectors."
	icon_state = "lucy"
	worn_state = "lucy"

/obj/item/clothing/under/anime/yoko
	name = "Yoko's Clothing"
	desc = "Good thing you wear it in a desert!"
	icon_state = "yoko"
	worn_state = "yoko"

/obj/item/clothing/under/anime/kamina
	name = "Kamina's Attire"
	desc = "Nice tattoos, Bro."
	icon_state = "kamina"
	worn_state = "kamina"

// === Tiny Miniskirts ===

/obj/item/clothing/under/anime/tiny_miniskirt_blue
	name = "Blue Tiny Miniskirt"
	desc = "On my station, all female members will be required to wear TINY MINISKIRTS!"
	icon_state = "miniskirt_blue"
	worn_state = "miniskirt_blue"

/obj/item/clothing/under/anime/tiny_miniskirt_red
	name = "Red Tiny Miniskirt"
	desc = "On my station, all female members will be required to wear TINY MINISKIRTS!"
	icon_state = "miniskirt_red"
	worn_state = "miniskirt_red"

/obj/item/clothing/under/anime/tiny_miniskirt_green
	name = "Green Tiny Miniskirt"
	desc = "On my station, all female members will be required to wear TINY MINISKIRTS!"
	icon_state = "miniskirt_green"
	worn_state = "miniskirt_green"

/obj/item/clothing/under/anime/tiny_miniskirt_yellow
	name = "Yellow Tiny Miniskirt"
	desc = "On my station, all female members will be required to wear TINY MINISKIRTS!"
	icon_state = "miniskirt_yellow"
	worn_state = "miniskirt_yellow"

/obj/item/clothing/under/anime/tiny_miniskirt_pink
	name = "Pink Tiny Miniskirt"
	desc = "On my station, all female members will be required to wear TINY MINISKIRTS!"
	icon_state = "miniskirt_pink"
	worn_state = "miniskirt_pink"
