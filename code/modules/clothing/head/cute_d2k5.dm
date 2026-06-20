/*
 * Cute animal-ear head cosmetics ported from d2k5.
 * Sprites: icons/mob/onmob/onmob_head_nt.dmi (worn), icons/obj/clothing/obj_head_nt.dmi (inv)
 */

/*
 * Cow ears
 * Uses on_update_icon for hair-colour blending, identical to /obj/item/clothing/head/kitty.
 */
/obj/item/clothing/head/cowears
	name = "cow ears"
	desc = "A pair of cute cow ears. Moo!"
	icon = 'icons/obj/clothing/obj_head_nt.dmi'
	icon_state = "cow"
	body_parts_covered = 0
	siemens_coefficient = 1.5
	item_icons = list()

/obj/item/clothing/head/cowears/on_update_icon(mob/living/carbon/human/user)
	if(!istype(user)) return
	var/icon/ears = new/icon("icon" = 'icons/mob/onmob/onmob_head_nt.dmi', "icon_state" = "cow")
	ears.Blend(user.head_hair_color, ICON_ADD)

	var/icon/earbit = new/icon("icon" = 'icons/mob/onmob/onmob_head_nt.dmi', "icon_state" = "cowinner")
	ears.Blend(earbit, ICON_OVERLAY)

/*
 * Bunny hood
 * Full hood covering head; uses item_icons[slot_head_str] to redirect the worn sprite
 * to the custom sheet (same mechanism as Vox helmets).
 */
/obj/item/clothing/head/bunnyhood
	name = "bunny hood"
	desc = "A cosy hood shaped like a bunny. Squeak!"
	icon = 'icons/obj/clothing/obj_head_nt.dmi'
	icon_state = "bunnyhood"
	body_parts_covered = HEAD
	flags_inv = BLOCKHAIR
	item_icons = list(
		slot_l_hand_str = 'icons/mob/onmob/items/lefthand_hats.dmi',
		slot_r_hand_str = 'icons/mob/onmob/items/righthand_hats.dmi',
		slot_head_str   = 'icons/mob/onmob/onmob_head_nt.dmi',
		)

/*
 * Kitty hood
 * Same as bunny hood but with kitty sprites.
 */
/obj/item/clothing/head/kittyhood
	name = "kitty hood"
	desc = "A plush hood with cat ears sewn on. Nyaa~"
	icon = 'icons/obj/clothing/obj_head_nt.dmi'
	icon_state = "kittyhood"
	body_parts_covered = HEAD
	flags_inv = BLOCKHAIR
	item_icons = list(
		slot_l_hand_str = 'icons/mob/onmob/items/lefthand_hats.dmi',
		slot_r_hand_str = 'icons/mob/onmob/items/righthand_hats.dmi',
		slot_head_str   = 'icons/mob/onmob/onmob_head_nt.dmi',
		)
