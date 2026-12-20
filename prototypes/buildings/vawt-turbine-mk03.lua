RECIPE {
    type = "recipe",
    name = "vawt-turbine-mk03",
    energy_required = 0.5,
    enabled = false,
    ingredients = {
        {type = "item", name = "shaft-mk03",           amount = 1},
        {type = "item", name = "anemometer-mk03",      amount = 1},
        {type = "item", name = "gearbox-mk03",         amount = 1},
        {type = "item", name = "processing-unit",      amount = 10},
        {type = "item", name = "small-parts-03",       amount = 400},
        {type = "item", name = "ns-material",          amount = 20},
        {type = "item", name = "utility-box-mk03",     amount = 2},
        {type = "item", name = "controler-mk03",       amount = 2},
        {type = "item", name = "electronics-mk03",     amount = 1},
        {type = "item", name = "super-steel",          amount = 60},
        {type = "item", name = "nxsb-alloy",           amount = 30},
        {type = "item", name = "plastic-bar",          amount = 40},
        {type = "item", name = "cf",                   amount = 200},
        {type = "item", name = "electric-engine-unit", amount = 1},
    },
    results = {
        {type = "item", name = "vawt-turbine-mk03", amount = 1}
    }
}:add_unlock("wind-mk03")

ITEM {
    type = "item",
    name = "vawt-turbine-mk03",
    icon = "__pyalternativeenergygraphics__/graphics/icons/vawt-turbine-mk03.png",
    icon_size = 64,
    flags = {},
    subgroup = "py-alternativeenergy-buildings-mk03",
    order = "fd",
    place_result = "vawt-turbine-mk03",
    stack_size = 10
}

local frame_sequence = py.range(1, 50)

ENTITY {
    type = "solar-panel",
    name = "vawt-turbine-mk03",
    icon = "__pyalternativeenergygraphics__/graphics/icons/vawt-turbine-mk03.png",
    icon_size = 64,
    flags = {"placeable-neutral", "player-creation"},
    collision_mask = {layers = {wind_layer = true, object = true, player = true, water_tile = true}},
    minable = {mining_time = 0.5, result = "vawt-turbine-mk03"},
    fast_replaceable_group = "vawt-turbine",
    max_health = 400,
    corpse = "big-remnants",
    dying_explosion = "medium-explosion",
    collision_box = {{-3.2, -3.2}, {3.2, 3.2}},
    selection_box = {{-3.5, -3.5}, {3.5, 3.5}},
    energy_source = {
        type = "electric",
        usage_priority = "solar",
        buffer_capacity = "50MJ",
        render_no_power_icon = false
    },
    production = "2.5MW",
    solar_coefficient_property = "py-wind-speed",
    performance_at_day = 1,
    performance_at_night = 1,
    working_sound = {
        sound = {filename = "__pyalternativeenergygraphics__/sounds/vawt-turbine-mk02.ogg", volume = 0.75},
        idle_sound = {filename = "__pyalternativeenergygraphics__/sounds/vawt-turbine-mk02.ogg", volume = 0.55},
    },
    draw_stateless_visualisations_in_ghost = true,
    tall = true,
    stateless_visualisation = {
        animation = {
            sheets = {
                {
                    filename = "__pyalternativeenergygraphics__/graphics/entity/vawt-turbine-mk03/ground.png",
                    width = 256,
                    height = 224,
                    line_length = 8,
                    frame_count = 56,
                    shift = util.by_pixel(0, 20),
                    animation_speed = 0.3,
                    variation_count = 1,
                    frame_sequence = frame_sequence
                },
                {
                    filename = "__pyalternativeenergygraphics__/graphics/entity/vawt-turbine-mk03/r1.png",
                    width = 128,
                    height = 416,
                    line_length = 15,
                    frame_count = 60,
                    shift = util.by_pixel(-64, -76),
                    animation_speed = 0.3,
                    variation_count = 1,
                    frame_sequence = frame_sequence
                },
                {
                    filename = "__pyalternativeenergygraphics__/graphics/entity/vawt-turbine-mk03/r2.png",
                    width = 128,
                    height = 416,
                    line_length = 15,
                    frame_count = 60,
                    shift = util.by_pixel(64, -76),
                    animation_speed = 0.3,
                    variation_count = 1,
                    frame_sequence = frame_sequence
                },
                {
                    filename = "__pyalternativeenergygraphics__/graphics/entity/vawt-turbine-mk03/l1.png",
                    width = 256,
                    height = 256,
                    line_length = 8,
                    frame_count = 56,
                    shift = util.by_pixel(0, -156),
                    animation_speed = 0.3,
                    draw_as_glow = true,
                    variation_count = 1,
                    frame_sequence = frame_sequence
                },
                {
                    filename = "__pyalternativeenergygraphics__/graphics/entity/vawt-turbine-mk03/a1.png",
                    width = 128,
                    height = 416,
                    line_length = 15,
                    frame_count = 60,
                    shift = util.by_pixel(-64, -76),
                    animation_speed = 0.3,
                    variation_count = 1,
                    frame_sequence = frame_sequence
                },
                {
                    filename = "__pyalternativeenergygraphics__/graphics/entity/vawt-turbine-mk03/a2.png",
                    width = 128,
                    height = 416,
                    line_length = 15,
                    frame_count = 60,
                    shift = util.by_pixel(64, -76),
                    animation_speed = 0.3,
                    variation_count = 1,
                    frame_sequence = frame_sequence
                },
                {
                    filename = "__pyalternativeenergygraphics__/graphics/entity/vawt-turbine-mk03/sh.png",
                    width = 64,
                    height = 224,
                    line_length = 8,
                    frame_count = 56,
                    shift = util.by_pixel(160, 20),
                    animation_speed = 0.3,
                    variation_count = 1,
                    frame_sequence = frame_sequence
                }
            }
        }
    }
}

data:extend {{
    type = "simple-entity-with-force",
    name = "vawt-turbine-mk03-collision",
    render_layer = "wires-above",
    icon = "__pyalternativeenergygraphics__/graphics/icons/vawt-turbine-mk03.png",
    icon_size = 64,
    flags = {"placeable-neutral", "player-creation", "not-on-map"},
    collision_box = {{-17.4, -17.4}, {17.4, 17.4}},
    collision_mask = {layers = {wind_layer = true}},
    selection_box = {{-3.5, -3.5}, {3.5, 3.5}},
    selectable_in_game = false,
    hidden = true,
    hidden_in_factoriopedia = true,
    picture = {
        filename = "__pyalternativeenergygraphics__/graphics/icons/filler.png",
        width = 4,
        height = 4,
    },
    created_effect = {
        type = "area",
        radius = 17.4,
        collision_mask = {layers = {wind_layer = true}},
        action_delivery = {
            type = "instant",
            target_effects = {{
                type = "script",
                effect_id = "turbine-area"
            }}
        }
    }
}}
