// NTStation: Romerol delivery items, flavor port from TauCetiClassic.
// Reuses Baystation's existing zombie infection reagent (/datum/reagent/zombie).
/obj/item/reagent_containers/glass/beaker/vial/romerol
	name = "romerol"
	desc = "As if in mockery, someone engraved in small print on the glass: \"Romerol. The REAL zombie powder.\""

/obj/item/reagent_containers/glass/beaker/vial/romerol/Initialize()
	. = ..()
	reagents.add_reagent(/datum/reagent/zombie, 15)

/obj/item/reagent_containers/hypospray/autoinjector/romerol
	name = "biowarfare autoinjector"
	desc = "A modified air-needle autoinjector used by operatives to commit warcrimes in the field. This one is left unlabelled."
	band_color = "#123524"
	starts_with = list(/datum/reagent/zombie = 5)
