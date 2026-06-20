// Joke/schizo objects ported from d2k5 (erika/ps3.dm), reimplemented on Bay APIs.
// Sprites: icons/obj/d2k5_joke_nt.dmi (ps3, bankofd2k5, vuvuzela), icons/obj/d2k5_brody_nt.dmi (brody)

/obj/item/toy/ps3
	name = "PlayStation 3"
	desc = "Has no games."
	icon = 'icons/obj/d2k5_joke_nt.dmi'
	icon_state = "ps3"
	throwforce = 5
	w_class = ITEM_SIZE_SMALL

/obj/item/bikehorn/airhorn/vuvuzela
	name = "modified clown vuvuzela"
	desc = "BBBZZZZZZZZZZZZZZZZ."
	icon = 'icons/obj/d2k5_joke_nt.dmi'
	icon_state = "vuvuzela"
	item_state = "vuvuzela"

/obj/structure/sign/bankofd2k5
	name = "Official Bank of D2K5"
	desc = "The sign of the Official Bank of D2K5."
	icon = 'icons/obj/d2k5_joke_nt.dmi'
	icon_state = "bankofd2k5"

/obj/structure/sign/brody
	name = "painting (Adrien Brody)"
	desc = "A painting of Adrien Brody."
	icon = 'icons/obj/d2k5_brody_nt.dmi'
	icon_state = "1"

/obj/structure/sign/brody/Initialize()
	. = ..()
	icon_state = "[rand(1, 16)]"
