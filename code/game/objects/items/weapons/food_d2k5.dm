// d2k5 gag food — subtypes reusing existing Bay sprites/reagents

/obj/item/reagent_containers/food/snacks/meatburger/penisburger
	name = "dubious burger"
	desc = "You're not sure what's in this burger. It has a distinctly phallic silhouette. Somehow still smells okay."

/obj/item/reagent_containers/food/drinks/milk/penismilk
	name = "dubious milk"
	desc = "A carton of suspiciously thick white liquid. It came from a farm, probably. The label has been scratched off."

// faggot — the actual British meat dish (sprite from d2k5 food.dmi). Kept under the original name.
/obj/item/reagent_containers/food/snacks/faggot
	name = "faggot"
	desc = "A great meal all round. Not a cord of wood."
	icon = 'icons/obj/d2k5_food_nt.dmi'
	icon_state = "faggot"
	filling_color = "#6b3d2b"
	center_of_mass = "x=16;y=10"
	nutriment_desc = list("meat" = 3)
	nutriment_amt = 3
	bitesize = 2

// Dong-pocket — gross gag pastry, same lineage as the dubious burger.
/obj/item/reagent_containers/food/snacks/dongpocket
	name = "Dong-pocket"
	desc = "The food of choice for the extra-seasoned traitor."
	icon = 'icons/obj/d2k5_food_nt.dmi'
	icon_state = "dongpocket"
	filling_color = "#c9a063"
	center_of_mass = "x=16;y=10"
	nutriment_desc = list("dubious filling" = 3)
	nutriment_amt = 4
	bitesize = 2
// The Buttbuster — d2k5's monstrous joke burger (32x64 sprite extracted from d2k5 buttbuster.dmi).
/obj/item/reagent_containers/food/snacks/superbiteburger/buttbuster
	name = "The Buttbuster"
	desc = "Merely looking at this monstrosity makes you feel like you're having a heart attack."
	icon = 'icons/obj/d2k5_buttbuster_nt.dmi'
	icon_state = "buttbuster"
	center_of_mass = "x=16;y=16"
	nutriment_desc = list("regret" = 10, "buns" = 10)
	nutriment_amt = 60
	volume = 240
	bitesize = 20

/singleton/cooking_recipe/buttbuster
	required_reagents = list(
		/datum/reagent/sodiumchloride = 5,
		/datum/reagent/blackpepper = 5
	)
	required_items = list(
		/obj/item/reagent_containers/food/snacks/superbiteburger,
		/obj/item/reagent_containers/food/snacks/superbiteburger
	)
	result_path = /obj/item/reagent_containers/food/snacks/superbiteburger/buttbuster
