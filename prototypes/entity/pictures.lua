local M = {}

local function flatten(ts)
  local out = {}
  for _, t in ipairs(ts) do
    for _, elem in ipairs(t) do
      out[#out+1] = elem
    end
  end
  return out
end

local all_base_rail_pictures = {}
pcall(function() all_base_rail_pictures = rail_pictures() end)
if not all_base_rail_pictures or next(all_base_rail_pictures) == nil then
  all_base_rail_pictures = {
    straight_rail_horizontal = {
      stone_path_background = { filename = "__base__/graphics/entity/rail/straight-rail-stone-path-background.png", width = 128, height = 128, hr_version = { filename = "__base__/graphics/entity/rail/hr-straight-rail-stone-path-background.png", width = 256, height = 256 } },
      stone_path = { filename = "__base__/graphics/entity/rail/straight-rail-stone-path.png", width = 128, height = 128, hr_version = { filename = "__base__/graphics/entity/rail/hr-straight-rail-stone-path.png", width = 256, height = 256 } },
      ties = { filename = "__base__/graphics/entity/rail/straight-rail-ties.png", width = 128, height = 128, hr_version = { filename = "__base__/graphics/entity/rail/hr-straight-rail-ties.png", width = 256, height = 256 } },
      backplates = { filename = "__base__/graphics/entity/rail/straight-rail-backplates.png", width = 128, height = 128, hr_version = { filename = "__base__/graphics/entity/rail/hr-straight-rail-backplates.png", width = 256, height = 256 } },
      metals = { filename = "__base__/graphics/entity/rail/straight-rail-metals.png", width = 128, height = 128, hr_version = { filename = "__base__/graphics/entity/rail/hr-straight-rail-metals.png", width = 256, height = 256 } }
    },
    straight_rail_vertical = {
      stone_path_background = { filename = "__base__/graphics/entity/rail/straight-rail-stone-path-background.png", width = 128, height = 128, hr_version = { filename = "__base__/graphics/entity/rail/hr-straight-rail-stone-path-background.png", width = 256, height = 256 } },
      stone_path = { filename = "__base__/graphics/entity/rail/straight-rail-stone-path.png", width = 128, height = 128, hr_version = { filename = "__base__/graphics/entity/rail/hr-straight-rail-stone-path.png", width = 256, height = 256 } },
      ties = { filename = "__base__/graphics/entity/rail/straight-rail-ties.png", width = 128, height = 128, hr_version = { filename = "__base__/graphics/entity/rail/hr-straight-rail-ties.png", width = 256, height = 256 } },
      backplates = { filename = "__base__/graphics/entity/rail/straight-rail-backplates.png", width = 128, height = 128, hr_version = { filename = "__base__/graphics/entity/rail/hr-straight-rail-backplates.png", width = 256, height = 256 } },
      metals = { filename = "__base__/graphics/entity/rail/straight-rail-metals.png", width = 128, height = 128, hr_version = { filename = "__base__/graphics/entity/rail/hr-straight-rail-metals.png", width = 256, height = 256 } }
    }
  }
end

local function triple_rail_pictures(direction, layers)
  local out = {}
  for _, layer in ipairs(layers) do
    local l = all_base_rail_pictures["straight_rail_" .. direction][layer]
    for i=-1,1 do
      local shift = { i * 2, 0 }
      if direction == "vertical" then
        shift = { 0, i * 2 }
      end

      out[#out+1] = {
        filename = l.filename,
        width = l.width,
        height = l.height,
        frame_count = 1,
        shift = shift,
        hr_version = {
          filename = l.hr_version.filename,
          width = l.hr_version.width,
          height = l.hr_version.height,
          frame_count = 1,
          shift = shift,
          scale = 0.5,
        }
      }
    end
  end
  return out
end

local all_layers = {"stone_path_background", "stone_path", "ties", "backplates", "metals"}
local rail_only_layers = {"backplates", "metals"}

local cargo_proto = data.raw["cargo-wagon"]["cargo-wagon"]
local wheels_layer = {}
if cargo_proto and cargo_proto.wheels then
  wheels_layer = cargo_proto.wheels
end
-- Ensure safe accessors
local function get_wheel_filename(w, idx)
  if not w then return "__base__/graphics/entity/cargo-wagon/cargo-wagon-wheels.png" end
  if w.filename then return w.filename end
  if w.filenames and w.filenames[idx] then return w.filenames[idx] end
  if w.sheet and w.sheet.filename then return w.sheet.filename end
  return "__base__/graphics/entity/cargo-wagon/cargo-wagon-wheels.png"
end
local function get_wheel_hr_filename(w, idx)
  if not w then return "" end
  if w.hr_version then
    if w.hr_version.filename then return w.hr_version.filename end
    if w.hr_version.filenames and w.hr_version.filenames[idx] then return w.hr_version.filenames[idx] end
    if w.hr_version.sheet and w.hr_version.sheet.filename then return w.hr_version.sheet.filename end
  end
  return ""
end

local wagon_layer = {}
if cargo_proto and cargo_proto.pictures and cargo_proto.pictures.layers then
  wagon_layer = cargo_proto.pictures.layers[1] or {}
end
local function get_wagon_filename(w, idx)
  if not w then return "__base__/graphics/entity/cargo-wagon/cargo-wagon.png" end
  if w.filename then return w.filename end
  if w.filenames and w.filenames[idx] then return w.filenames[idx] end
  if w.sheet and w.sheet.filename then return w.sheet.filename end
  return "__base__/graphics/entity/cargo-wagon/cargo-wagon.png"
end
local function get_wagon_hr_filename(w, idx)
  if not w then return "" end
  if w.hr_version then
    if w.hr_version.filename then return w.hr_version.filename end
    if w.hr_version.filenames and w.hr_version.filenames[idx] then return w.hr_version.filenames[idx] end
    if w.hr_version.sheet and w.hr_version.sheet.filename then return w.hr_version.sheet.filename end
  end
  return ""
end

local cargo_wagon_layers = {
  horizontal = {
    {
      filename = get_wheel_filename(wheels_layer, 1) or "__base__/graphics/entity/cargo-wagon/cargo-wagon-wheels.png",
      width = wheels_layer.width or 1,
      height = wheels_layer.height or 1,
      y = (wheels_layer.height or 1) * 8,
      frame_count = 1,
      shift = {-2, -0.25},
      hr_version = {
        filename = (wheels_layer.hr_version and wheels_layer.hr_version.filenames) and get_wheel_hr_filename(wheels_layer, 3) or "",
        width = wheels_layer.hr_version and wheels_layer.hr_version.width or 1,
        height = wheels_layer.hr_version and wheels_layer.hr_version.height or 1,
        frame_count = 1,
        shift = {-2, -0.25},
        scale = 0.5,
      },
    },
    {
      filename = get_wheel_filename(wheels_layer, 2) or wheels_layer.filenames[1] or "__base__/graphics/entity/cargo-wagon/cargo-wagon-wheels.png",
      width = wheels_layer.width or 1,
      height = wheels_layer.height or 1,
      y = (wheels_layer.height or 1) * 8,
      frame_count = 1,
      shift = {2, -0.25},
      hr_version = {
        filename = get_wheel_hr_filename(wheels_layer, 7),
        width = wheels_layer.hr_version and wheels_layer.hr_version.width or 1,
        height = wheels_layer.hr_version and wheels_layer.hr_version.height or 1,
        frame_count = 1,
        shift = {2, -0.25},
        scale = 0.5,
      },
    },
    {
      filename = get_wagon_filename(wagon_layer, 3),
      width = wagon_layer.width or 1,
      height = wagon_layer.height or 1,
      frame_count = 1,
      shift = wagon_layer.shift or {0,0},
      hr_version = {
        filename = get_wagon_hr_filename(wagon_layer, 3),
        height = wagon_layer.hr_version and wagon_layer.hr_version.height or 1,
        width = wagon_layer.hr_version and wagon_layer.hr_version.width or 1,
        frame_count = 1,
        shift = wagon_layer.shift or {0,0},
        scale = 0.5,
      }
    },
  },
  vertical = {
    {
      filename = get_wheel_filename(wheels_layer, 1),
      width = wheels_layer.width or 1,
      height = wheels_layer.height or 1,
      y = 0,
      frame_count = 1,
      shift = {0, 2.5},
      hr_version = {
        filename = get_wheel_hr_filename(wheels_layer, 1),
        width = wheels_layer.hr_version and wheels_layer.hr_version.width or 1,
        height = wheels_layer.hr_version and wheels_layer.hr_version.height or 1,
        frame_count = 1,
        shift = {0, 2.5},
        scale = 0.5,
      },
    },
    {
      filename = get_wagon_filename(wagon_layer, 1),
      width = wagon_layer.width or 1,
      height = wagon_layer.height or 1,
      frame_count = 1,
      shift = wagon_layer.shift or {0, 0},
      hr_version = {
        filename = get_wagon_hr_filename(wagon_layer, 1),
        height = wagon_layer.hr_version and wagon_layer.hr_version.height or 1,
        width = wagon_layer.hr_version and wagon_layer.hr_version.width or 1,
        frame_count = 1,
        shift = wagon_layer.shift or {0, 0},
        scale = 0.5,
      }
    }
  },
}

M.railloader_structure_horizontal = {
  filename = "__railloader__/graphics/railloader/structure-horizontal.png",
  priority = "extra-high",
  width = 188,
  height = 210,
  frame_count = 1,
}

M.railloader_structure_vertical = {
  filename = "__railloader__/graphics/railloader/structure-vertical.png",
  priority = "extra-high",
  width = 188,
  height = 210,
  frame_count = 1,
}

local railloader_horizontal = {
  layers = flatten{
    triple_rail_pictures("horizontal", all_layers),
    cargo_wagon_layers.horizontal,
    { M.railloader_structure_horizontal },
  },
}

local railloader_vertical = {
  layers = flatten{
    triple_rail_pictures("vertical", all_layers),
    cargo_wagon_layers.vertical,
    { M.railloader_structure_vertical },
  },
}

M.railloader_proxy_animations = {
  north = railloader_vertical,
  east = railloader_horizontal,
  south = railloader_vertical,
  west = railloader_horizontal,
}

M.railunloader_horizontal = {
  layers = flatten{
    {
      {
        filename = "__railloader__/graphics/railunloader/structure-horizontal.png",
        width = 384,
        height = 256,
        frame_count = 1,
        scale = 0.5,
      },
    },
    triple_rail_pictures("horizontal", rail_only_layers),
  },
}

M.railunloader_vertical = {
  layers = flatten{
    {
      {
        filename = "__railloader__/graphics/railunloader/structure-vertical.png",
        width = 256,
        height = 384,
        frame_count = 1,
        scale = 0.5,
      },
    },
    triple_rail_pictures("vertical", rail_only_layers),
  },
}

local railunloader_proxy_horizontal = {
  layers = flatten{
    M.railunloader_horizontal.layers,
    cargo_wagon_layers.horizontal,
  },
}

local railunloader_proxy_vertical = {
  layers = flatten{
    M.railunloader_vertical.layers,
    cargo_wagon_layers.vertical,
  },
}

M.railunloader_proxy_animations = {
  north = railunloader_proxy_vertical,
  east = railunloader_proxy_horizontal,
  south = railunloader_proxy_vertical,
  west = railunloader_proxy_horizontal,
}

M.empty_sheet = {
  filename = "__core__/graphics/add-icon.png",
  priority = "very-low",
  width = 1,
  height = 1,
}

M.empty_animation = {
  filename = "__core__/graphics/add-icon.png",
  priority = "very-low",
  width = 1,
  height = 1,
  frame_count = 0,
}

return M
