/obj/item/clothing/glasses
	/// Corrects only the monochromacy quirk while worn in the eyes slot.
	var/corrects_monochromacy = FALSE

/// Monochrome filters use their type as the trait source. Keep brain trauma independent.
/datum/client_colour/monochrome/quirk

/mob/living/carbon/human/add_client_colour(datum/client_colour/new_color, source, force = FALSE)
	if (source == QUIRK_TRAIT && new_color == /datum/client_colour/monochrome)
		new_color = /datum/client_colour/monochrome/quirk
	return ..()

/datum/quirk/monochromatic/add_to_holder(mob/living/new_holder, quirk_transfer, client/client_source, unique = TRUE, announce = TRUE)
	. = ..()
	if (!. || !ishuman(new_holder))
		return .
	RegisterSignal(new_holder, COMSIG_MOB_EQUIPPED_ITEM, PROC_REF(on_equip_glasses))
	RegisterSignal(new_holder, COMSIG_MOB_UNEQUIPPED_ITEM, PROC_REF(on_remove_glasses))
	on_equip_glasses(new_holder, new_holder.get_item_by_slot(ITEM_SLOT_EYES), ITEM_SLOT_EYES)

/datum/quirk/monochromatic/remove_from_current_holder(quirk_transfer)
	UnregisterSignal(quirk_holder, list(COMSIG_MOB_EQUIPPED_ITEM, COMSIG_MOB_UNEQUIPPED_ITEM))
	return ..()

/datum/quirk/monochromatic/proc/on_equip_glasses(mob/living/carbon/human/wearer, obj/item/clothing/glasses/frame, slot)
	SIGNAL_HANDLER
	if (slot == ITEM_SLOT_EYES && istype(frame) && frame.corrects_monochromacy)
		wearer.remove_client_colour(QUIRK_TRAIT)

/datum/quirk/monochromatic/proc/on_remove_glasses(mob/living/carbon/human/wearer, obj/item/clothing/glasses/frame)
	SIGNAL_HANDLER
	if (frame == wearer.glasses && istype(frame) && frame.corrects_monochromacy)
		wearer.add_client_colour(/datum/client_colour/monochrome/quirk, QUIRK_TRAIT)
