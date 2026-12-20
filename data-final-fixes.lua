py.global_item_replacer("uranium-238", "u-238")
py.global_item_replacer("uranium-235", "u-235")

data.raw.recipe["neutron-pyvoid-fluid"] = nil
data.raw.recipe["vitrified-glass-pyvoid"] = nil

FLUID("combustion-mixture1"):hide()
RECIPE("gasturbinemk01"):remove_unlock("energy-1"):hide()
RECIPE("gasturbinemk02"):remove_unlock("machines-mk03"):hide()
RECIPE("gasturbinemk03"):remove_unlock("machines-mk04"):hide()
ITEM("gasturbinemk01"):hide()
ITEM("gasturbinemk02"):hide()
ITEM("gasturbinemk03"):hide()
