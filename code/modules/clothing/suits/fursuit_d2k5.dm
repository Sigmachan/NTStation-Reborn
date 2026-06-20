/*
 * Fursuit/costume suits ported from d2k5.
 * Inventory sprites: icons/obj/clothing/obj_suit_nt.dmi
 * Worn sprites:      icons/mob/onmob/onmob_suit_nt.dmi
 *
 * Skipped (no sprite data in d2k5 sheets): fursuit (base), xenosuit, lxmsuit, xenosciencesuit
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
