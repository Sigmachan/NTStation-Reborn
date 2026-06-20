// Costume suits ported from d2k5 (Bay clothing API).
// Inventory: icons/obj/clothing/obj_suit_nt.dmi  Worn: icons/mob/onmob/onmob_suit_nt.dmi

/obj/item/clothing/suit/costume
	icon = 'icons/obj/clothing/obj_suit_nt.dmi'
	item_icons = list(
		slot_wear_suit_str = 'icons/mob/onmob/onmob_suit_nt.dmi',
	)

/obj/item/clothing/suit/costume/reapercape
	name = "reaper cape"
	desc = "A flowing cape fit for a harvester of souls."
	icon_state = "reapercape"
	item_state = "reapercape"
	w_class = ITEM_SIZE_NORMAL
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS|LEGS

/obj/item/clothing/suit/costume/revancoat
	name = "revan's coat"
	desc = "A dark hooded coat steeped in the ways of the Force."
	icon_state = "revancoat"
	item_state = "revancoat"
	w_class = ITEM_SIZE_NORMAL
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS|LEGS

/obj/item/clothing/suit/costume/johnny_coat
	name = "Johnny~~"
	desc = "Johnny~~"
	icon_state = "johnny_coat"
	item_state = "johnny_coat"
	w_class = ITEM_SIZE_NORMAL
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS

/obj/item/clothing/suit/costume/scratch
	name = "Scratch Jacket"
	desc = "A dapper white jacket."
	icon_state = "scratchjacket"
	item_state = "scratchjacket"
	w_class = ITEM_SIZE_NORMAL
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS

/obj/item/clothing/suit/costume/cyborg
	name = "cyborg suit"
	desc = "A suit for a cyborg costume. BEEP BOOP."
	icon_state = "cyborg_death"
	item_state = "cyborg_death"
	w_class = ITEM_SIZE_NORMAL
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS|LEGS

/obj/item/clothing/suit/costume/medicaltunic
	name = "female medical tunic"
	desc = "A form-fitting medical tunic."
	icon_state = "medicaltunic"
	item_state = "medicaltunic"
	w_class = ITEM_SIZE_NORMAL
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS

/obj/item/clothing/suit/costume/haruko
	name = "Haruko's Vespa Gear"
	desc = "FLCL-inspired riding gear. Vespa not included."
	icon_state = "haruko_vespa"
	item_state = "haruko_vespa"
	w_class = ITEM_SIZE_NORMAL
	body_parts_covered = UPPER_TORSO|LOWER_TORSO|ARMS
