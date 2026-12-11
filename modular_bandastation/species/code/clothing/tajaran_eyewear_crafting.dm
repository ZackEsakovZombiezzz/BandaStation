/datum/crafting_recipe/tajaran_eyewear
	abstract_type = /datum/crafting_recipe/tajaran_eyewear
	category = CAT_EQUIPMENT
	time = 2 SECONDS
	tool_behaviors = list(TOOL_SCREWDRIVER, TOOL_WIRECUTTER)
	crafting_flags = CRAFT_SKIP_MATERIALS_PARITY

/datum/crafting_recipe/tajaran_eyewear/med_veil
	result = /obj/item/clothing/glasses/hud/health/tajaran_veil
	reqs = list(/obj/item/clothing/glasses/tajaran/veil = 1, /obj/item/clothing/glasses/hud/health = 1)

/datum/crafting_recipe/tajaran_eyewear/med_visor
	result = /obj/item/clothing/glasses/hud/health/tajaran_visor
	reqs = list(/obj/item/clothing/glasses/tajaran/visor = 1, /obj/item/clothing/glasses/hud/health = 1)

/datum/crafting_recipe/tajaran_eyewear/sec_veil
	result = /obj/item/clothing/glasses/hud/security/tajaran_veil
	reqs = list(/obj/item/clothing/glasses/tajaran/veil = 1, /obj/item/clothing/glasses/hud/security = 1)

/datum/crafting_recipe/tajaran_eyewear/sec_visor
	result = /obj/item/clothing/glasses/hud/security/tajaran_visor
	reqs = list(/obj/item/clothing/glasses/tajaran/visor = 1, /obj/item/clothing/glasses/hud/security = 1)

/datum/crafting_recipe/tajaran_eyewear/sci_veil
	result = /obj/item/clothing/glasses/science/tajaran_veil
	reqs = list(/obj/item/clothing/glasses/tajaran/veil = 1, /obj/item/clothing/glasses/science = 1)

/datum/crafting_recipe/tajaran_eyewear/sci_visor
	result = /obj/item/clothing/glasses/science/tajaran_visor
	reqs = list(/obj/item/clothing/glasses/tajaran/visor = 1, /obj/item/clothing/glasses/science = 1)

/datum/crafting_recipe/tajaran_eyewear/mes_veil
	result = /obj/item/clothing/glasses/meson/tajaran_veil
	reqs = list(/obj/item/clothing/glasses/tajaran/veil = 1, /obj/item/clothing/glasses/meson = 1)

/datum/crafting_recipe/tajaran_eyewear/mes_visor
	result = /obj/item/clothing/glasses/meson/tajaran_visor
	reqs = list(/obj/item/clothing/glasses/tajaran/visor = 1, /obj/item/clothing/glasses/meson = 1)

/datum/crafting_recipe/tajaran_eyewear/mat_visor
	result = /obj/item/clothing/glasses/material/tajaran_visor
	reqs = list(/obj/item/clothing/glasses/tajaran/visor = 1, /obj/item/clothing/glasses/material = 1)

/datum/crafting_recipe/tajaran_eyewear/diag_visor
	result = /obj/item/clothing/glasses/hud/diagnostic/tajaran_visor
	reqs = list(/obj/item/clothing/glasses/tajaran/visor = 1, /obj/item/clothing/glasses/hud/diagnostic = 1)
