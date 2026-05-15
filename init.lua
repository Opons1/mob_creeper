local S = minetest.get_translator("creeper_creeper_mod")


-- simple creeper settings
local user_run_velocity = 				tonumber(minetest.settings:get("creeper_creeper_mod.run_velocity")) or 2.5
local user_damage = 					tonumber(minetest.settings:get("creeper_creeper_mod.damage")) or 25
local user_reach = 						tonumber(minetest.settings:get("creeper_creeper_mod.reach")) or 4
local user_explosion_radius = 			tonumber(minetest.settings:get("creeper_creeper_mod.explosion_radius")) or 10
local user_explosion_damage_radius = 	tonumber(minetest.settings:get("creeper_creeper_mod.explosion_damage_radius")) or 4
local user_explosion_timer = 			tonumber(minetest.settings:get("creeper_creeper_mod.explosion_timer")) or 3
local user_hp_min = 					tonumber(minetest.settings:get("creeper_creeper_mod.hp_min")) or 15
local user_hp_max = 					tonumber(minetest.settings:get("creeper_creeper_mod.hp_max")) or 30
local user_view_range = 				tonumber(minetest.settings:get("creeper_creeper_mod.view_range")) or 18
local user_max_light = 					tonumber(minetest.settings:get("creeper_creeper_mod.max_light")) or 8
local user_light_damage = 				tonumber(minetest.settings:get("creeper_creeper_mod.light_damage")) or 0
local user_light_damage_min =			tonumber(minetest.settings:get("creeper_creeper_mod.light_damage_min")) or 14
local user_chance = 					tonumber(minetest.settings:get("creeper_creeper_mod.chance")) or 10000
local user_interval =					tonumber(minetest.settings:get("creeper_creeper_mod.interval")) or 30
local user_makes_footstep_sound = 		minetest.settings:get_bool("creeper_creeper_mod.makes_footstep_sound") ~= false
local user_force_explode =				minetest.settings:get_bool("creeper_creeper_mod.force_explode")
local user_attack_monsters = 			minetest.settings:get_bool("creeper_creeper_mod.attack_monsters")
local user_attack_animals =				minetest.settings:get_bool("creeper_creeper_mod.attack_animals") ~= false
local user_attack_npcs =				minetest.settings:get_bool("creeper_creeper_mod.attack_npcs") ~= false

-- not so simple creeper settings
local charge_enable =					minetest.settings:get_bool("charge_creeper_mod.enable") ~= false
local charge_run_velocity = 			tonumber(minetest.settings:get("charged_creeper_mod.run_velocity")) or 2.5
local charge_damage = 					tonumber(minetest.settings:get("charged_creeper_mod.damage")) or 50
local charge_reach = 					tonumber(minetest.settings:get("charged_creeper_mod.reach")) or 4
local charge_explosion_radius = 		tonumber(minetest.settings:get("charged_creeper_mod.explosion_radius")) or 20
local charge_explosion_damage_radius = 	tonumber(minetest.settings:get("charged_creeper_mod.explosion_damage_radius")) or 20
local charge_explosion_timer = 			tonumber(minetest.settings:get("charged_creeper_mod.explosion_timer")) or 3
local charge_hp_min = 					tonumber(minetest.settings:get("charged_creeper_mod.hp_min")) or 8
local charge_hp_max = 					tonumber(minetest.settings:get("charged_creeper_mod.hp_max")) or 50
local charge_view_range = 				tonumber(minetest.settings:get("charged_creeper_mod.view_range")) or 18
local charge_max_light = 				tonumber(minetest.settings:get("charged_creeper_mod.max_light")) or 8
local charge_light_damage = 			tonumber(minetest.settings:get("charged_creeper_mod.light_damage")) or 0
local charge_light_damage_min =			tonumber(minetest.settings:get("charged_creeper_mod.light_damage_min")) or 14
local charge_chance = 					tonumber(minetest.settings:get("charged_creeper_mod.chance")) or 100000 -- Don't work good in this time
local charge_interval =					tonumber(minetest.settings:get("charged_creeper_mod.interval")) or 120
local charge_makes_footstep_sound = 	minetest.settings:get_bool("charged_creeper_mod.makes_footstep_sound") ~= false
local charge_force_explode =			minetest.settings:get_bool("charged_creeper_mod.force_explode")
local charge_attack_monsters = 			minetest.settings:get_bool("charged_creeper_mod.attack_monsters")
local charge_attack_animals = 			minetest.settings:get_bool("charged_creeper_mod.attack_animals")
local charge_attack_npcs = 				minetest.settings:get_bool("charged_creeper_mod.attack_npcs")

function merge_tables(table1, table2)
    local merged_table = {}

    for key, value in pairs(table1) do
        merged_table[key] = value
    end

    for key, value in pairs(table2) do
        merged_table[key] = value
    end

    return merged_table
end

function repeat_effect(self)
	if self.object and self.object:get_pos() and not self.is_exploded then
		mobs:effect(self.object:get_pos(), 50, "tnt_smoke.png", 3, 6, 2, 10)
		minetest.after(3, function() repeat_effect(self) end)
	end
end

local register_creeper_defination = {
	type = "monster",
	passive = false,
	walk_chance = 85,
	stand_chance = 15,
	walk_velocity = 2,
	light_damage_max = 15,
	armor = 200,
	pushable = false,
	collisionbox = {-0.3, -0.01, -0.3, 0.3, 1.69, 0.3},
	visual_size = { x = 3, y = 3 },
	visual = "mesh",
	pathfinding = 1,
	mesh = "mobs_mc_creeper.b3d",
	runaway = false,
	attack_type = "explode",
	explosion_timer = 3,
	knock_back = true,
	stop_to_explode = false,
	drops = {
		{
			name = "techage:gun_powder",
			chance = 1,
			min = 0,
			max = 4,
		}
	},
	sounds = {
		attack = "tnt_ignite",
		death = "mobs_mc_creeper_death",
		damage = "mobs_mc_creeper_hurt",
		fuse = "tnt_ignite",
		explode = "tnt_explode",
		distance = 16
	},
	animation = {
		stand_start = 0, stand_end = 0,
		walk_start = 0, walk_end = 40, walk_speed = 48,
		run_start = 0, run_end = 40, run_speed = 48,
		hurt_start = 110, hurt_end = 139,
		death_start = 140, death_end = 189,
		look_start = 50, look_end = 108,
	},
	floats = 1,
	fear_height = 4,

	on_rightclick = function(self, clicker)
	    if self.is_exploded == nil then
			self.is_exploded = false
		elseif self.is_exploded == true then
			return
		end

		if user_force_explode then
			local item = clicker:get_wielded_item()
			if string.find(item:get_name(), "flint_and_steel") then
				if not minetest.is_creative_enabled(clicker:get_player_name()) then
					-- Wear tool
					local wdef = item:get_definition()
					item:add_wear(1000)
					-- Tool break sound
					if item:get_count() == 0 and wdef.sound and wdef.sound.breaks then
						minetest.sound_play(wdef.sound.breaks, {pos = clicker:get_pos(), gain = 0.5}, true)
					end
					clicker:set_wielded_item(item)
				end

				mobs:effect(self.object:get_pos(), 50, "tnt_smoke.png", 3, 6, 2, 10)
				self.is_exploded = true
				self:mob_sound(self.sounds.fuse)
				minetest.after(self.explosion_timer, function()
					mobs:boom(self, self.object:get_pos(), self.explosion_radius, self.explosion_damage_radius)
					self.object:remove()
				end)
			end
		end
	end
}

mobs:register_mob("creeper_creeper_mod:creeper", merge_tables(register_creeper_defination, {
	reach = user_reach,
	run_velocity = user_run_velocity,
	hp_min = user_hp_min,
	hp_max = user_hp_max,
	light_damage = user_light_damage,
	light_damage_min = user_light_damage_min,
	damage = user_damage, -- in this time don't work
	textures = {"mobs_mc_creeper.png", "mobs_mc_empty.png"},
	makes_footstep_sound = user_makes_footstep_sound,
	explosion_radius = user_explosion_radius,
	explosion_damage_radius = user_explosion_damage_radius,
	view_range = user_view_range,
	attack_monsters = user_attack_monsters,
	attack_animals = user_attack_animals,
	attack_npc = user_attack_npcs
}))

mobs:register_mob("creeper_creeper_mod:charge_creeper", merge_tables(register_creeper_defination, {
	reach = charge_reach,
	run_velocity = charge_run_velocity,
	hp_min = charge_hp_min,
	hp_max = charge_hp_max,
	light_damage = charge_light_damage,
	light_damage_min = charge_light_damage_min,
	damage = charge_damage, -- in this time don't work
	textures = {"mobs_mc_creeper_charge.png", "mobs_mc_creeper_charge_field.png"}, -- charge field don't work, because of this I just replace color to red
	makes_footstep_sound = charge_makes_footstep_sound,
	explosion_radius = charge_explosion_radius,
	explosion_damage_radius = charge_explosion_damage_radius,
	view_range = charge_view_range,
	attack_monsters = charge_attack_monsters,
	attack_animals = charge_attack_animals,
	attack_npc = charge_attack_npcs,
	visual_size = { x = 4, y = 4 },
	collisionbox = {-0.7, -0.01, -0.5, 0.5, 2, 0.5},
	selectionbox = {-0.7, -0.01, -0.5, 0.5, 2, 0.5},
	glow = 3,
	on_spawn = function(self)
		repeat_effect(self)
	end,
	on_rightclick = function(self, clicker)
	    if self.is_exploded == nil then
			self.is_exploded = false
		elseif self.is_exploded == true then
			return
		end

		if charge_force_explode then
			local item = clicker:get_wielded_item()
			if string.find(item:get_name(), "flint_and_steel") then
				if not minetest.is_creative_enabled(clicker:get_player_name()) then
					-- Wear tool
					local wdef = item:get_definition()
					item:add_wear(1000)
					-- Tool break sound
					if item:get_count() == 0 and wdef.sound and wdef.sound.breaks then
						minetest.sound_play(wdef.sound.breaks, {pos = clicker:get_pos(), gain = 0.5}, true)
					end
					clicker:set_wielded_item(item)
				end

				mobs:effect(self.object:get_pos(), 50, "tnt_smoke.png", 3, 6, 2, 10)
				self.is_exploded = true
				self:mob_sound(self.sounds.fuse)
				minetest.after(self.explosion_timer, function()
					mobs:boom(self, self.object:get_pos(), self.explosion_radius, self.explosion_damage_radius)
					self.object:remove()
				end)
			end
		end
	end
}))


mobs:spawn({
	name = "creeper_creeper_mod:creeper",
	nodes = {"group:crumbly", "group:cracky"},
	max_light = user_max_light,
	min_light = 0,
	chance = user_chance,
	interval = user_interval,
	min_height = -31000,
	max_height = 31000
})

if charge_enable then
	mobs:spawn({
		name = "creeper_creeper_mod:charge_creeper",
		nodes = {"group:crumbly", "group:cracky"},
		max_light = charge_max_light,
		min_light = 0,
		chance = charge_chance,
		interval = charge_interval,
		min_height = -31000,
		max_height = 31000
	})
end

mobs:register_egg("creeper_creeper_mod:creeper", S("Creeper"), "mobs_mc_spawn_icon_creeper.png", 1)
mobs:register_egg("creeper_creeper_mod:charge_creeper", S("Charge creeper"), "mobs_mc_spawn_icon_charge_creeper.png", 1)

-- Thanks luanti/minetest and mineclonia for this!

