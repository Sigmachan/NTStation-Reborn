// Costume masks ported from d2k5 (Bay clothing API).
// Inventory: icons/obj/clothing/obj_mask_nt.dmi  Worn: icons/mob/onmob/onmob_mask_nt.dmi

/obj/item/clothing/mask/costume
	icon = 'icons/obj/clothing/obj_mask_nt.dmi'
	item_icons = list(
		slot_wear_mask_str = 'icons/mob/onmob/onmob_mask_nt.dmi',
	)

/obj/item/clothing/mask/costume/reapermask
	name = "reaper mask"
	desc = "A skull-like mask. The face of death itself."
	icon_state = "reapermask"
	body_parts_covered = FACE|EYES

/obj/item/clothing/mask/costume/owl
	name = "Owl mask"
	desc = "Hoot hoot. A feathered owl mask."
	icon_state = "owl"
	body_parts_covered = FACE|EYES

/obj/item/clothing/mask/costume/combine
	name = "elite combine helmet"
	desc = "Standard issue for Overwatch elite soldiers."
	icon_state = "combine"
	body_parts_covered = FACE|EYES

/obj/item/clothing/mask/costume/revanmask
	name = "mandalorian mask"
	desc = "A T-visored mask in the Mandalorian style."
	icon_state = "revanmask"
	body_parts_covered = FACE|EYES
