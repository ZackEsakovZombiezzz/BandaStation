/obj/item/clothing/glasses/tajaran
	abstract_type = /obj/item/clothing/glasses/tajaran
	icon = 'modular_bandastation/species/icons/obj/tajaran_eyewear.dmi'
	worn_icon = 'modular_bandastation/species/icons/mob/tajaran_eyewear.dmi'
	inhand_icon_state = "glasses"
	gender = NEUTER
	var/obj/item/clothing/glasses/regular/prescription_glasses

/obj/item/clothing/glasses/tajaran/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/tajaran_color_correction)

/obj/item/clothing/glasses/tajaran/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if (!istype(tool, /obj/item/clothing/glasses/regular))
		return ..()
	var/obj/item/clothing/glasses/regular/glasses = tool
	if (prescription_glasses)
		balloon_alert(user, "очки уже вставлены!")
		return ITEM_INTERACT_BLOCKING
	if (!(TRAIT_NEARSIGHTED_CORRECTED in glasses.clothing_traits))
		balloon_alert(user, "нужны исправные очки!")
		return ITEM_INTERACT_BLOCKING
	if (!user.transferItemToLoc(glasses, src))
		return ITEM_INTERACT_BLOCKING

	fit_prescription_glasses(glasses)
	balloon_alert(user, "очки вставлены")
	return ITEM_INTERACT_SUCCESS


/obj/item/clothing/glasses/tajaran/proc/fit_prescription_glasses(obj/item/clothing/glasses/regular/glasses)
	prescription_glasses = glasses
	attach_clothing_traits(TRAIT_NEARSIGHTED_CORRECTED)

/obj/item/clothing/glasses/tajaran/click_alt(mob/user)
	. = ..()
	if (!prescription_glasses || !user.can_perform_action(src, NEED_DEXTERITY | NEED_HANDS))
		return
	user.put_in_hands(prescription_glasses)
	return CLICK_ACTION_SUCCESS

/obj/item/clothing/glasses/tajaran/examine(mob/user)
	. = ..()
	if (prescription_glasses)
		. += span_notice("Внутри установлены диоптрийные очки. [EXAMINE_HINT("Alt-Click")], чтобы вынуть их.")
	else
		. += span_notice("Сюда можно вставить диоптрийные очки.")

/obj/item/clothing/glasses/tajaran/Exited(atom/movable/gone, direction)
	. = ..()
	if (gone == prescription_glasses)
		prescription_glasses = null
		detach_clothing_traits(TRAIT_NEARSIGHTED_CORRECTED)

/obj/item/clothing/glasses/tajaran/Destroy()
	if (prescription_glasses)
		var/turf/destination = get_turf(src)
		if (destination)
			prescription_glasses.forceMove(destination)
		else
			QDEL_NULL(prescription_glasses)
	return ..()

/obj/item/clothing/glasses/tajaran/veil
	name = "Tajaran veil"
	desc = "Традиционная адомайская вуаль из полупрозрачной ткани."
	icon_state = "tajblind"

/obj/item/clothing/glasses/tajaran/visor
	name = "Tajaran visor"
	desc = "Адомайский визор с линзами для коррекции цветовосприятия."
	icon_state = "tajvisor_a"

/obj/item/clothing/glasses/tajaran/visor/b
	icon_state = "tajvisor_b"

/obj/item/clothing/glasses/tajaran/visor/c
	icon_state = "tajvisor_c"

/obj/item/clothing/glasses/tajaran/visor/d
	icon_state = "tajvisor_d"

/obj/item/clothing/glasses/tajaran/visor/e
	icon_state = "tajvisor_e"

/obj/item/clothing/glasses/tajaran/visor/f
	icon_state = "tajvisor_f"

/obj/item/clothing/glasses/tajaran/visor/g
	icon_state = "tajvisor_g"

/obj/item/clothing/glasses/hud/health/tajaran_veil
	name = "Tajaran medical veil"
	desc = "Показывает состояние здоровья людей и других гуманоидов."
	icon = 'modular_bandastation/species/icons/obj/tajaran_eyewear.dmi'
	worn_icon = 'modular_bandastation/species/icons/mob/tajaran_eyewear.dmi'
	icon_state = "tajblind_med"
	inhand_icon_state = "glasses"
	gender = NEUTER

/obj/item/clothing/glasses/hud/health/tajaran_veil/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/tajaran_color_correction)

/obj/item/clothing/glasses/hud/health/tajaran_visor
	name = "Tajaran medical visor"
	desc = "Показывает состояние здоровья людей и других гуманоидов."
	icon = 'modular_bandastation/species/icons/obj/tajaran_eyewear.dmi'
	worn_icon = 'modular_bandastation/species/icons/mob/tajaran_eyewear.dmi'
	icon_state = "tajvisor_med"
	inhand_icon_state = "glasses"
	gender = NEUTER

/obj/item/clothing/glasses/hud/health/tajaran_visor/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/tajaran_color_correction)

/obj/item/clothing/glasses/hud/security/tajaran_veil
	name = "Tajaran security veil"
	desc = "Показывает статус идентификации и записи службы безопасности."
	icon = 'modular_bandastation/species/icons/obj/tajaran_eyewear.dmi'
	worn_icon = 'modular_bandastation/species/icons/mob/tajaran_eyewear.dmi'
	icon_state = "tajblind_sec"
	inhand_icon_state = "glasses"
	gender = NEUTER

/obj/item/clothing/glasses/hud/security/tajaran_veil/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/tajaran_color_correction)

/obj/item/clothing/glasses/hud/security/tajaran_visor
	name = "Tajaran security visor"
	desc = "Показывает статус идентификации и записи службы безопасности."
	icon = 'modular_bandastation/species/icons/obj/tajaran_eyewear.dmi'
	worn_icon = 'modular_bandastation/species/icons/mob/tajaran_eyewear.dmi'
	icon_state = "tajvisor_sec"
	inhand_icon_state = "glasses"
	gender = NEUTER

/obj/item/clothing/glasses/hud/security/tajaran_visor/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/tajaran_color_correction)

/obj/item/clothing/glasses/science/tajaran_veil
	name = "Tajaran science veil"
	desc = "Анализирует реагенты и объекты, представляющие исследовательский интерес."
	icon = 'modular_bandastation/species/icons/obj/tajaran_eyewear.dmi'
	worn_icon = 'modular_bandastation/species/icons/mob/tajaran_eyewear.dmi'
	icon_state = "tajblind_sci"
	inhand_icon_state = "glasses"
	gender = NEUTER

/obj/item/clothing/glasses/science/tajaran_veil/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/tajaran_color_correction)

/obj/item/clothing/glasses/science/tajaran_visor
	name = "Tajaran science visor"
	desc = "Анализирует реагенты и объекты, представляющие исследовательский интерес."
	icon = 'modular_bandastation/species/icons/obj/tajaran_eyewear.dmi'
	worn_icon = 'modular_bandastation/species/icons/mob/tajaran_eyewear.dmi'
	icon_state = "tajvisor_sci"
	inhand_icon_state = "glasses"
	gender = NEUTER

/obj/item/clothing/glasses/science/tajaran_visor/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/tajaran_color_correction)

/obj/item/clothing/glasses/meson/tajaran_veil
	name = "Tajaran engineering veil"
	desc = "Показывает структуру стен и рельефа. Защищён от сварочных вспышек."
	icon = 'modular_bandastation/species/icons/obj/tajaran_eyewear.dmi'
	worn_icon = 'modular_bandastation/species/icons/mob/tajaran_eyewear.dmi'
	icon_state = "tajblind_engi"
	inhand_icon_state = "glasses"
	gender = NEUTER
	flash_protect = FLASH_PROTECTION_WELDER_SENSITIVE

/obj/item/clothing/glasses/meson/tajaran_veil/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/tajaran_color_correction)

/obj/item/clothing/glasses/meson/tajaran_visor
	name = "Tajaran engineering visor"
	desc = "Показывает структуру стен и рельефа. Защищён от сварочных вспышек."
	icon = 'modular_bandastation/species/icons/obj/tajaran_eyewear.dmi'
	worn_icon = 'modular_bandastation/species/icons/mob/tajaran_eyewear.dmi'
	icon_state = "tajvisor_mes"
	inhand_icon_state = "glasses"
	gender = NEUTER
	flash_protect = FLASH_PROTECTION_WELDER_SENSITIVE

/obj/item/clothing/glasses/meson/tajaran_visor/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/tajaran_color_correction)

/obj/item/clothing/glasses/material/tajaran_visor
	name = "Tajaran material scanner visor"
	desc = "Помогает замечать руду и предметы сквозь породу."
	icon = 'modular_bandastation/species/icons/obj/tajaran_eyewear.dmi'
	worn_icon = 'modular_bandastation/species/icons/mob/tajaran_eyewear.dmi'
	icon_state = "tajvisor_mat"
	inhand_icon_state = "glasses"
	gender = NEUTER

/obj/item/clothing/glasses/material/tajaran_visor/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/tajaran_color_correction)

/obj/item/clothing/glasses/hud/diagnostic/tajaran_visor
	name = "Tajaran diagnostic visor"
	desc = "Показывает состояние ИИ, киборгов и другой техники. Защищён от сварочных вспышек."
	icon = 'modular_bandastation/species/icons/obj/tajaran_eyewear.dmi'
	worn_icon = 'modular_bandastation/species/icons/mob/tajaran_eyewear.dmi'
	icon_state = "tajvisor_diag"
	inhand_icon_state = "glasses"
	gender = NEUTER
	flash_protect = FLASH_PROTECTION_WELDER_SENSITIVE

/obj/item/clothing/glasses/hud/diagnostic/tajaran_visor/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/tajaran_color_correction)
