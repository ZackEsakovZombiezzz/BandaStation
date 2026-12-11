#define TRAIT_COLORBLIND_CORRECTED "tajaran_colorblind_corrected"

/datum/element/tajaran_color_correction
	element_flags = ELEMENT_DETACH_ON_HOST_DESTROY

/datum/element/tajaran_color_correction/Attach(obj/item/clothing/glasses/target)
	if (!istype(target))
		return ELEMENT_INCOMPATIBLE

	. = ..()
	RegisterSignal(target, COMSIG_ITEM_EQUIPPED, PROC_REF(on_equipped))
	RegisterSignal(target, COMSIG_ITEM_DROPPED, PROC_REF(on_dropped))
	if (ishuman(target.loc))
		var/mob/living/carbon/human/wearer = target.loc
		on_equipped(target, wearer, wearer.get_slot_by_item(target))

/datum/element/tajaran_color_correction/Detach(obj/item/clothing/glasses/source, ...)
	UnregisterSignal(source, list(COMSIG_ITEM_EQUIPPED, COMSIG_ITEM_DROPPED))
	if (ishuman(source.loc))
		on_dropped(source, source.loc)
	return ..()

/datum/element/tajaran_color_correction/proc/on_equipped(obj/item/source, mob/living/carbon/human/wearer, slot)
	SIGNAL_HANDLER

	if (!(slot & ITEM_SLOT_EYES) || !ishuman(wearer))
		return
	if (!HAS_TRAIT(wearer, TRAIT_COLORBLIND_CORRECTED))
		RegisterSignal(wearer, SIGNAL_ADDTRAIT(TRAIT_COLORBLIND), PROC_REF(suppress_monochromacy))
	ADD_TRAIT(wearer, TRAIT_COLORBLIND_CORRECTED, REF(source))
	suppress_monochromacy(wearer)
	wearer.update_client_colour()

/datum/element/tajaran_color_correction/proc/on_dropped(obj/item/source, mob/living/carbon/human/wearer)
	SIGNAL_HANDLER

	if (!ishuman(wearer) || !HAS_TRAIT_FROM(wearer, TRAIT_COLORBLIND_CORRECTED, REF(source)))
		return
	REMOVE_TRAIT(wearer, TRAIT_COLORBLIND_CORRECTED, REF(source))
	if (HAS_TRAIT(wearer, TRAIT_COLORBLIND_CORRECTED))
		return
	UnregisterSignal(wearer, SIGNAL_ADDTRAIT(TRAIT_COLORBLIND))
	if (QDELETED(wearer))
		return

	for (var/datum/client_colour/monochrome/effect in wearer.client_colours)
		ADD_TRAIT(wearer, TRAIT_COLORBLIND, effect.type)
	wearer.update_client_colour()

/datum/element/tajaran_color_correction/proc/suppress_monochromacy(mob/living/carbon/human/wearer)
	SIGNAL_HANDLER

	var/list/monochrome_sources = list()
	for (var/source as anything in GET_TRAIT_SOURCES(wearer, TRAIT_COLORBLIND))
		if (ispath(source, /datum/client_colour/monochrome))
			monochrome_sources += source
	if (length(monochrome_sources))
		REMOVE_TRAIT(wearer, TRAIT_COLORBLIND, monochrome_sources)

/mob/living/carbon/human/get_client_colour_filters()
	if (!HAS_TRAIT(src, TRAIT_COLORBLIND_CORRECTED) || !length(client_colours))
		return ..()

	var/list/original_colours = client_colours
	var/list/corrected_colours = original_colours.Copy()
	for (var/datum/client_colour/monochrome/effect in original_colours)
		corrected_colours -= effect
	client_colours = corrected_colours
	. = ..()
	client_colours = original_colours

#undef TRAIT_COLORBLIND_CORRECTED
