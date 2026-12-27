--[[

]]--

local S = techage.S
local M = minetest.get_meta
local MP = minetest.get_modpath("techage")

local settings = {
	symbol_item = "techage:construction_board_EN",
}

doclib.create_manual("techage", "DE", settings)
doclib.create_manual("techage", "EN", settings)
doclib.create_manual("techage", "FR", settings)
doclib.create_manual("techage", "pt-BR", settings)
doclib.create_manual("techage", "RU", settings)
doclib.create_manual("techage", "ES", settings)

local content
content = dofile(MP.."/doc/manual_DE.lua")
doclib.add_to_manual("techage", "DE", content)
content = dofile(MP.."/doc/manual_ta1_DE.lua")
doclib.add_to_manual("techage", "DE", content)
content = dofile(MP.."/doc/manual_ta2_DE.lua")
doclib.add_to_manual("techage", "DE", content)
content = dofile(MP.."/doc/manual_ta3_DE.lua")
doclib.add_to_manual("techage", "DE", content)
content = dofile(MP.."/doc/manual_ta4_DE.lua")
doclib.add_to_manual("techage", "DE", content)
content = dofile(MP.."/doc/manual_ta5_DE.lua")
doclib.add_to_manual("techage", "DE", content)

content = dofile(MP.."/doc/manual_EN.lua")
doclib.add_to_manual("techage", "EN", content)
content = dofile(MP.."/doc/manual_ta1_EN.lua")
doclib.add_to_manual("techage", "EN", content)
content = dofile(MP.."/doc/manual_ta2_EN.lua")
doclib.add_to_manual("techage", "EN", content)
content = dofile(MP.."/doc/manual_ta3_EN.lua")
doclib.add_to_manual("techage", "EN", content)
content = dofile(MP.."/doc/manual_ta4_EN.lua")
doclib.add_to_manual("techage", "EN", content)
content = dofile(MP.."/doc/manual_ta5_EN.lua")
doclib.add_to_manual("techage", "EN", content)

content = dofile(MP.."/doc/manual_FR.lua")
doclib.add_to_manual("techage", "FR", content)
content = dofile(MP.."/doc/manual_ta1_FR.lua")
doclib.add_to_manual("techage", "FR", content)
content = dofile(MP.."/doc/manual_ta2_FR.lua")
doclib.add_to_manual("techage", "FR", content)
content = dofile(MP.."/doc/manual_ta3_FR.lua")
doclib.add_to_manual("techage", "FR", content)
content = dofile(MP.."/doc/manual_ta4_FR.lua")
doclib.add_to_manual("techage", "FR", content)
content = dofile(MP.."/doc/manual_ta5_FR.lua")
doclib.add_to_manual("techage", "FR", content)

content = dofile(MP.."/doc/manual_pt-BR.lua")
doclib.add_to_manual("techage", "pt-BR", content)
content = dofile(MP.."/doc/manual_ta1_pt-BR.lua")
doclib.add_to_manual("techage", "pt-BR", content)
content = dofile(MP.."/doc/manual_ta2_pt-BR.lua")
doclib.add_to_manual("techage", "pt-BR", content)
content = dofile(MP.."/doc/manual_ta3_pt-BR.lua")
doclib.add_to_manual("techage", "pt-BR", content)
content = dofile(MP.."/doc/manual_ta4_pt-BR.lua")
doclib.add_to_manual("techage", "pt-BR", content)
content = dofile(MP.."/doc/manual_ta5_pt-BR.lua")
doclib.add_to_manual("techage", "pt-BR", content)

content = dofile(MP.."/doc/manual_RU.lua")
doclib.add_to_manual("techage", "RU", content)
content = dofile(MP.."/doc/manual_ta1_RU.lua")
doclib.add_to_manual("techage", "RU", content)
content = dofile(MP.."/doc/manual_ta2_RU.lua")
doclib.add_to_manual("techage", "RU", content)
content = dofile(MP.."/doc/manual_ta3_RU.lua")
doclib.add_to_manual("techage", "RU", content)
content = dofile(MP.."/doc/manual_ta4_RU.lua")
doclib.add_to_manual("techage", "RU", content)
content = dofile(MP.."/doc/manual_ta5_RU.lua")
doclib.add_to_manual("techage", "RU", content)

content = dofile(MP.."/doc/manual_ES.lua")
doclib.add_to_manual("techage", "ES", content)
content = dofile(MP.."/doc/manual_ta1_ES.lua")
doclib.add_to_manual("techage", "ES", content)
content = dofile(MP.."/doc/manual_ta2_ES.lua")
doclib.add_to_manual("techage", "ES", content)
content = dofile(MP.."/doc/manual_ta3_ES.lua")
doclib.add_to_manual("techage", "ES", content)
content = dofile(MP.."/doc/manual_ta4_ES.lua")
doclib.add_to_manual("techage", "ES", content)
content = dofile(MP.."/doc/manual_ta5_ES.lua")
doclib.add_to_manual("techage", "ES", content)


local board_box = {
	type = "wallmounted",
    wall_side = {-16/32, -11/32, -16/32,   -15/32, 6/16, 8/16},
}

--- @param langcode A string, for `doclib.formspec`.
local function register_board_node(node_name, langcode, def)
	local nodedef = {
		drawtype = "nodebox",
		node_box = board_box,
		selection_box = board_box,

		paramtype2 = "wallmounted",
		paramtype = "light",
		use_texture_alpha = techage.CLIP,
		sunlight_propagates = true,
		is_ground_content = false,
		groups = {choppy = 2, oddly_breakable_by_hand = 2, flammable = 2},
		sounds = default.node_sound_wood_defaults(),

		on_receive_fields = function(pos, formname, fields, player)
			local player_name = player:get_player_name()
			if core.is_protected(pos, player_name) then
				return
			end
			M(pos):set_string("formspec", doclib.formspec(pos, "techage", langcode, fields))
		end,
	}
	for k, v in pairs(def) do
		nodedef[k] = v
	end

	core.register_node(node_name, nodedef)
end

register_board_node("techage:construction_board", "DE", {
	description = "TA Konstruktionsplan (DE)",
	inventory_image = 'techage_constr_plan_inv_de.png',
	tiles = {"techage_constr_plan_de.png"},

	after_place_node = function(pos, placer, itemstack)
		M(pos):set_string("infotext", "TA Konstruktionsplan (DE)")
		M(pos):set_string("formspec", doclib.formspec(pos, "techage", "DE"))
	end,
})

minetest.register_craft({
	output = "techage:construction_board",
	recipe = {
		{"default:stick", "default:stick", "default:stick"},
		{"default:paper", "default:paper", "default:paper"},
		{"default:paper", "default:paper", "default:paper"},
	},
})

register_board_node("techage:construction_board_EN", "EN", {
	description = "TA Construction Board (EN)",
	inventory_image = 'techage_constr_plan_inv.png',
	tiles = {"techage_constr_plan.png"},

	after_place_node = function(pos, placer, itemstack)
		M(pos):set_string("infotext", "TA Construction Board (EN)")
		M(pos):set_string("formspec", doclib.formspec(pos, "techage", "EN"))
	end,
})

minetest.register_craft({
	output = "techage:construction_board_EN",
	recipe = {
		{"default:stick", "default:paper", "default:stick"},
		{"default:paper", "default:paper", "default:paper"},
		{"default:paper", "default:paper", "default:paper"},
	},
})

register_board_node("techage:construction_board_FR", "FR", {
	description = "TA Construction Board (FR)",
	inventory_image = 'techage_constr_plan_inv_fr.png',
	tiles = {"techage_constr_plan_fr.png"},

	after_place_node = function(pos, placer, itemstack)
		M(pos):set_string("infotext", "TA Construction Board (FR)")
		M(pos):set_string("formspec", doclib.formspec(pos, "techage", "FR"))
	end,
})

minetest.register_craft({
	output = "techage:construction_board_FR",
	recipe = {
		{"default:paper", "default:stick", "default:paper"},
		{"default:paper", "default:stick", "default:paper"},
		{"default:paper", "default:stick", "default:paper"},
	},
})

register_board_node("techage:construction_board_pt_BR", "pt_BR", {
	description = "TA Placa de construção (pt-BR)",
	inventory_image = 'techage_constr_plan_inv_br.png',
	tiles = {"techage_constr_plan_br.png"},

	after_place_node = function(pos, placer, itemstack)
		M(pos):set_string("infotext", "TA Placa de construção (pt-BR)")
		M(pos):set_string("formspec", doclib.formspec(pos, "techage", "pt-BR"))
	end,
})

minetest.register_craft({
	output = "techage:construction_board_pt_BR",
	recipe = {
		{"default:stick", "default:stick", "default:paper"},
		{"default:paper", "default:paper", "default:paper"},
		{"default:paper", "default:paper", "default:paper"},
	},
})

register_board_node("techage:construction_board_RU", "RU", {
	description = "TA Construction Board (RU)",
	inventory_image = 'techage_constr_plan_inv_ru.png',
	tiles = {"techage_constr_plan_ru.png"},

	after_place_node = function(pos, placer, itemstack)
		M(pos):set_string("infotext", "План строительства ТА (RU)")
		M(pos):set_string("formspec", doclib.formspec(pos, "techage", "RU"))
	end,
})

minetest.register_craft({
	output = "techage:construction_board_RU",
	recipe = {
		{"default:paper", "default:paper", "default:paper"},
		{"default:paper", "default:paper", "default:paper"},
		{"default:paper", "default:paper", "default:paper"},
	},
})

register_board_node("techage:construction_board_ES", "ES", {
	description = "TA plano de construcción de bloques (ES)",
	inventory_image = 'techage_constr_plan_inv_es.png',
	tiles = {"techage_constr_plan_es.png"},

	after_place_node = function(pos, placer, itemstack)
		M(pos):set_string("infotext", "TA plano de construcción de bloques (ES)")
		M(pos):set_string("formspec", doclib.formspec(pos, "techage", "ES"))
	end,
})

minetest.register_craft({
	output = "techage:construction_board_ES",
	recipe = {
		{"default:paper", "default:stick", "default:paper"},
		{"default:paper", "default:paper", "default:paper"},
		{"default:paper", "default:stick", "default:paper"},
	},
})

minetest.register_craft({
  type = "shapeless",
	output = "techage:construction_board_EN",
	recipe = {"techage:construction_board"},
})

minetest.register_craft({
  type = "shapeless",
	output = "techage:construction_board",
	recipe = {"techage:construction_board_RU"},
})

minetest.register_craft({
  type = "shapeless",
	output = "techage:construction_board_pt_BR",
	recipe = {"techage:construction_board_EN"},
})

minetest.register_craft({
  type = "shapeless",
	output = "techage:construction_board_RU",
	recipe = {"techage:construction_board_pt_BR"},
})

--
-- Legacy API functions
--
--
-- Fallback manual chapters
--
-- External mods (ta4_jetpack, ta4_addons, ...) register their manual
-- chapters through techage.add_to_manual. Most of them only ship an
-- EN chapter set. Staging the EN set and flushing it after all mods
-- loaded lets us add it to a language only when that language has
-- no chapter set of its own with the same first title. Without the
-- staging, every EN chapter set would be appended to every language,
-- duplicating the localized version once a translation exists.
--
local manual_fallbacks = {} -- ordered list of {key = first title, content = chapter set}
local manual_own_titles = {} -- language -> set of first titles registered through techage.add_to_manual

local function manual_content(titles, texts, items, plans)
	return {titles = titles, texts = texts, images = items or {}, plans = plans or {}}
end

function techage.add_to_manual(language, titles, texts, items, plans)
	if language == "EN" then
		doclib.add_to_manual("techage", "EN", manual_content(titles, texts, items, plans))
		local key = titles and titles[1]
		if key then
			manual_fallbacks[#manual_fallbacks + 1] = {key = key, content = manual_content(titles, texts, items, plans)}
		end
	else
		doclib.add_to_manual("techage", language, manual_content(titles, texts, items, plans))
		local key = titles and titles[1]
		if key then
			manual_own_titles[language] = manual_own_titles[language] or {}
			manual_own_titles[language][key] = true
		end
	end
end

function techage.flush_manual_fallbacks()
	for _, fallback in ipairs(manual_fallbacks) do
		for _, lang in ipairs({"DE", "FR", "pt-BR", "RU", "ES"}) do
			if not (manual_own_titles[lang] and manual_own_titles[lang][fallback.key]) then
				doclib.add_to_manual("techage", lang, fallback.content)
			end
		end
	end
	manual_fallbacks = {}
end

minetest.register_on_mods_loaded(techage.flush_manual_fallbacks)

function techage.add_manual_items(table_with_items)
	for name, image in pairs(table_with_items) do
		doclib.add_manual_image("techage", "EN", name, image)
		doclib.add_manual_image("techage", "FR", name, image)
		doclib.add_manual_image("techage", "DE", name, image)
		doclib.add_manual_image("techage", "pt-BR", name, image)
		doclib.add_manual_image("techage", "RU", name, image)
		doclib.add_manual_image("techage", "ES", name, image)
	end
end

function techage.add_manual_plans(table_with_plans)
	for name, plan in pairs(table_with_plans) do
		doclib.add_manual_plan("techage", "EN", name, plan)
		doclib.add_manual_plan("techage", "FR", name, plan)
		doclib.add_manual_plan("techage", "DE", name, plan)
		doclib.add_manual_plan("techage", "pt-BR", name, plan)
		doclib.add_manual_plan("techage", "RU", name, plan)
		doclib.add_manual_plan("techage", "ES", name, plan)
	end
end
