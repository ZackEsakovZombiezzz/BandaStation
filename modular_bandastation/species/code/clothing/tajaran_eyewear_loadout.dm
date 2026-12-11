/datum/loadout_item/glasses/tajaran_veil
	name = "Таяранская вуаль"
	item_path = /obj/item/clothing/glasses/tajaran/veil

/datum/loadout_item/glasses/tajaran_visor_a
	name = "Таяранский визор (A)"
	item_path = /obj/item/clothing/glasses/tajaran/visor

/datum/loadout_item/glasses/tajaran_visor_b
	name = "Таяранский визор (B)"
	item_path = /obj/item/clothing/glasses/tajaran/visor/b

/datum/loadout_item/glasses/tajaran_visor_c
	name = "Таяранский визор (C)"
	item_path = /obj/item/clothing/glasses/tajaran/visor/c

/datum/loadout_item/glasses/tajaran_visor_d
	name = "Таяранский визор (D)"
	item_path = /obj/item/clothing/glasses/tajaran/visor/d

/datum/loadout_item/glasses/tajaran_visor_e
	name = "Таяранский визор (E)"
	item_path = /obj/item/clothing/glasses/tajaran/visor/e

/datum/loadout_item/glasses/tajaran_visor_f
	name = "Таяранский визор (F)"
	item_path = /obj/item/clothing/glasses/tajaran/visor/f

/datum/loadout_item/glasses/tajaran_visor_g
	name = "Таяранский визор (G)"
	item_path = /obj/item/clothing/glasses/tajaran/visor/g

/datum/quirk/item_quirk/nearsighted/give_item_to_holder(obj/item/quirk_item, list/valid_slots, flavour_text, default_location = "у ваших ног", notify_player = FALSE)
	var/mob/living/carbon/human/wearer = quirk_holder
	var/obj/item/clothing/glasses/tajaran/eyewear = wearer.glasses
	if (!istype(eyewear) || eyewear.prescription_glasses || !HAS_TRAIT_FROM(eyewear, TRAIT_ITEM_OBJECTIVE_BLOCKED, "Loadout"))
		return ..()
	if (!ispath(quirk_item, /obj/item/clothing/glasses/regular) || !(LOCATION_EYES in valid_slots) || notify_player)
		return ..()

	var/obj/item/clothing/glasses/regular/glasses = new quirk_item(eyewear)
	eyewear.fit_prescription_glasses(glasses)
