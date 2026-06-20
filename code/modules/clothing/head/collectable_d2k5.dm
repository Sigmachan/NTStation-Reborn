/*
 * D2k5 collectable hats ported to Bay.
 * Only /obj/item/clothing/head/collectable/centcom was absent from Bay's collectable.dm.
 *
 * Already in Bay (skipped): chef, paper, swat, tophat, captain, police, beret, welding
 *
 * Inventory sprites: icons/obj/clothing/obj_collecthat_nt.dmi
 * Worn sprites:      icons/mob/onmob/onmob_collecthat_nt.dmi
 */

/obj/item/clothing/head/collectable/centcom
	name = "collectable centcom hat"
	desc = "A collectable replica of a CentCom official's hat. Looking very official."
	icon = 'icons/obj/clothing/obj_collecthat_nt.dmi'
	icon_state = "centcom"
	body_parts_covered = 0
	item_icons = list(
		slot_l_hand_str = 'icons/mob/onmob/items/lefthand_hats.dmi',
		slot_r_hand_str = 'icons/mob/onmob/items/righthand_hats.dmi',
		slot_head_str   = 'icons/mob/onmob/onmob_collecthat_nt.dmi'
	)
