/*
 * Fursuit/costume suits ported from d2k5.
 * Inventory sprites: icons/obj/clothing/obj_suit_nt.dmi
 * Worn sprites:      icons/mob/onmob/onmob_suit_nt.dmi
 *
 * lxmsuit (Xenomorph Maid) worn sprite sourced from icons/mob/alien.dmi (lxmaid).
 * Still skipped (no sprite data anywhere in d2k5): xenosuit, xenosciencesuit (xenobiosuit).
 */

/obj/item/clothing/suit/fursuit
	name = "fursuit"
	desc = "Now everyone will want to burn you with plasma fires."
	icon = 'icons/obj/clothing/obj_suit_nt.dmi'
	icon_state = "narkysuit"
	item_icons = list(
		slot_wear_suit_str = 'icons/mob/onmob/onmob_suit_nt.dmi',
	)
	item_state = "narkysuit"
	w_class = ITEM_SIZE_NORMAL
	flags_inv = HIDEGLOVES
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS|LEGS

/obj/item/clothing/suit/fursuit/narky
	name = "giant furfag suit"
	desc = "You are the bringer of fur faggotry."
	icon_state = "narkysuit"
	item_state = "narkysuit"

/obj/item/clothing/suit/fursuit/lxmsuit
	name = "xenomorph maid costume"
	desc = "A plush xenomorph costume, complete with a frilly maid apron. Service with a hiss."
	icon_state = "lxmsuit"
	item_state = "lxmsuit"