/*
 * D2k5 footwear ported to Bay.
 * Inventory sprites: icons/obj/clothing/obj_shoes_nt.dmi
 * Worn sprites:      icons/mob/onmob/onmob_shoes_nt.dmi
 *
 * Skipped (no inventory sprite in d2k5 shoes.dmi): jag (jagboots worn-only)
 */

/obj/item/clothing/shoes/d2k5
	icon = 'icons/obj/clothing/obj_shoes_nt.dmi'
	item_icons = list(
		slot_shoes_str = 'icons/mob/onmob/onmob_shoes_nt.dmi'
	)

/obj/item/clothing/shoes/d2k5/sanic
	name = "sanic the hedgehog shoes"
	desc = "Gotta go fast! These bright blue sneakers grant uncanny stability."
	icon_state = "sanic"
	item_flags = ITEM_FLAG_NOSLIP

/obj/item/clothing/shoes/d2k5/vans
	name = "vans"
	desc = "A pair of classic Vans slip-ons. Gnarly."
	icon_state = "vans"

/obj/item/clothing/shoes/d2k5/brown_blackstockings
	name = "brown shoes with black stockings"
	desc = "Brown shoes worn over sleek black stockings."
	icon_state = "brown_blackstockings"

/obj/item/clothing/shoes/d2k5/brown_whitestockings
	name = "brown shoes with white stockings"
	desc = "Brown shoes worn over classic white stockings."
	icon_state = "brown_whitestockings"

/obj/item/clothing/shoes/d2k5/red_whitestockings
	name = "red shoes with white stockings"
	desc = "Bright red shoes worn over white stockings."
	icon_state = "red_whitestockings"

/obj/item/clothing/shoes/d2k5/boots_wstockings
	name = "boots with black stockings"
	desc = "Sturdy boots worn over black stockings."
	icon_state = "boots_wstockings"

/obj/item/clothing/shoes/d2k5/reaperboots
	name = "reaper boots"
	desc = "Dark boots for the discerning harvester of souls."
	icon_state = "reaperboots"

/obj/item/clothing/shoes/d2k5/jagboots
	name = "brown shoes with pink and black stockings"
	desc = "Brown shoes worn over striped pink and black stockings."
	icon_state = "jagboots"
