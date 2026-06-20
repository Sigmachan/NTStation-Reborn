// Costume headwear ported from d2k5 (Bay clothing API).
// Inventory: icons/obj/clothing/obj_head_nt.dmi  Worn: icons/mob/onmob/onmob_head_nt.dmi

/obj/item/clothing/head/costume
	icon = 'icons/obj/clothing/obj_head_nt.dmi'
	item_icons = list(
		slot_l_hand_str = 'icons/mob/onmob/items/lefthand_hats.dmi',
		slot_r_hand_str = 'icons/mob/onmob/items/righthand_hats.dmi',
		slot_head_str = 'icons/mob/onmob/onmob_head_nt.dmi',
	)

/obj/item/clothing/head/costume/reaperhelmet
	name = "reaper helmet"
	desc = "A grim hood that conceals the face. Spooky."
	icon_state = "reaperhelmet"
	body_parts_covered = HEAD

/obj/item/clothing/head/costume/revanhood
	name = "revan's coat hood"
	desc = "A dark hood worn by a fallen Jedi."
	icon_state = "revanhood"
	body_parts_covered = HEAD

/obj/item/clothing/head/costume/e_officerhat
	name = "Enclave Officer's Hat"
	desc = "A peaked cap for the discerning Enclave officer."
	icon_state = "e_officerhat"
	body_parts_covered = 0

/obj/item/clothing/head/costume/stockingcap
	name = "stocking cap"
	desc = "Don we now our gay apparel~"
	icon_state = "stockingcap"
	body_parts_covered = 0
