// NTStation (d2k5v2): pregnancy, reimplemented from d2k5's pregnancy-disease onto modern Bay.
// Self-contained condition on the human mob: progressed from Life(), triggered by the
// gestaltrix reagent, ended by alcohol or toxins.

#define PREGNANCY_FINAL_STAGE 5
#define PREGNANCY_TICKS_PER_STAGE 60

/mob/living/carbon/human/var/pregnancy_stage = 0
/mob/living/carbon/human/var/pregnancy_progress = 0

/mob/living/carbon/human/proc/become_pregnant()
	if(pregnancy_stage > 0)
		return FALSE
	pregnancy_stage = 1
	pregnancy_progress = 0
	to_chat(src, SPAN_NOTICE("You feel a strange fluttering deep in your abdomen..."))
	return TRUE

/mob/living/carbon/human/proc/end_pregnancy(miscarriage = TRUE)
	pregnancy_stage = 0
	pregnancy_progress = 0
	if(miscarriage)
		to_chat(src, SPAN_WARNING("A sharp cramp passes through your abdomen as the pregnancy ends."))

/mob/living/carbon/human/proc/handle_pregnancy()
	if(pregnancy_stage <= 0)
		return
	if(reagents && (reagents.get_reagent_amount(/datum/reagent/ethanol) >= 5 || reagents.get_reagent_amount(/datum/reagent/toxin) >= 3))
		if(prob(15))
			end_pregnancy(TRUE)
			return
	pregnancy_progress++
	switch(pregnancy_stage)
		if(2)
			if(prob(2))
				to_chat(src, SPAN_WARNING("Your stomach feels larger."))
		if(3)
			if(prob(2))
				to_chat(src, SPAN_WARNING("Your stomach hurts..."))
		if(4)
			if(prob(2))
				to_chat(src, SPAN_WARNING("Your muscles ache and your belly feels heavy."))
				take_organ_damage(1)
	if(pregnancy_progress < PREGNANCY_TICKS_PER_STAGE)
		return
	pregnancy_progress = 0
	pregnancy_stage++
	if(pregnancy_stage >= PREGNANCY_FINAL_STAGE)
		give_birth()

/mob/living/carbon/human/proc/give_birth()
	set waitfor = FALSE
	pregnancy_stage = 0
	pregnancy_progress = 0
	visible_message(SPAN_DANGER("\The [src] doubles over as something tears its way out of them!"), SPAN_DANGER("Something tears its way out of you!"))
	adjustBruteLoss(5)
	Weaken(4)
	var/mob/living/carbon/human/monkey/baby = new(get_turf(src))
	var/babygender = pick("boy", "girl")
	var/default_name = babygender == "boy" ? "baby boy" : "baby girl"
	var/chosen = sanitize(input(src, "You just gave birth! It's a [babygender]! Name it:", "It's a [babygender]!", default_name) as text|null)
	var/final_name = (length(chosen) ? copytext(chosen, 1, MAX_NAME_LEN) : default_name)
	baby.SetName(final_name)
	baby.real_name = final_name

/datum/reagent/gestaltrix
	name = "Gestaltrix"
	description = "An experimental fertility compound. Effects on ingestion are... rapid."
	taste_description = "maternity"
	color = "#f7c0d8"

/datum/reagent/gestaltrix/affect_ingest(mob/living/carbon/M, removed)
	if(ishuman(M))
		var/mob/living/carbon/human/H = M
		H.become_pregnant()

#undef PREGNANCY_FINAL_STAGE
#undef PREGNANCY_TICKS_PER_STAGE
