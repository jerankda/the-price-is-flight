local _, ns = ...
-- Item IDs cross-checked against the installed Forever Polestar guide data.
-- Items are intentionally listed by ID; the client supplies localized names and icons.
ns.itemPool = {
  2589, 2592, 4306, 4338, 14047, 14342, 14256, -- cloth
  2318, 2319, 4234, 4304, 8170, -- leather
  2770, 2771, 2772, 3858, 10620, 2840, 2841, 3575, 3860, 12359, -- ore and bars
  2447, 765, 2450, 3818, 3821, 13466, -- herbs
  10940, 11083, 11137, 11176, 16204, 10938, 11082, 11135, 16203, 14343, 14344, -- enchanting
  10051, 22251, -- bags
  929, 13444, 3385, 5634, 6048, 6050, 3827, 20004, 20007, -- consumables
  6057, 13478, 12228, 13939, 13945, 6325, 6328, 6326, 13482, 13484, 20012, -- recipes
  12163, 12164, 7983, 7984, 7985, 7989, -- plans
  7926, 7927, 7928, 7930, 7933, 7935, 7936, 7937, 7941, 3855, 3484, 3485, -- equipment
  -- Additional materials, consumables, crafted equipment and bags
  2996, -- Bolt of Linen Cloth
  2997, -- Bolt of Woolen Cloth
  2934, -- Ruined Leather Scraps
  12810, -- Enchanted Leather
  17012, -- Core Leather
  2776, -- Gold Ore
  2842, -- Silver Bar
  3576, -- Tin Bar
  3577, -- Gold Bar
  3859, -- Steel Bar
  6037, -- Truesilver Bar
  11370, -- Dark Iron Ore
  11371, -- Dark Iron Bar
  12360, -- Arcanite Bar
  814, -- Flask of Oil
  3383, -- Elixir of Wisdom
  3388, -- Lesser Troll's Blood Elixir
  3390, -- Elixir of Lesser Agility
  3391, -- Elixir of Ogre Strength
  3823, -- Lesser Invisibility Potion
  6052, -- Nature Protection Potion
  8951, -- Elixir of Defense
  9224, -- Potion of Demon Slaying
  9264, -- Elixir of Shadow Power
  13445, -- Elixir of Greater Defense
  13459, -- Greater Shadow Protection Potion
  13512, -- Flask of Supreme Power
  4245, -- Small Silk Pack
  14529, -- Runecloth Bandage
  14530, -- Heavy Runecloth Bandage
  6450, -- Silk Bandage
  6451, -- Heavy Silk Bandage
  8544, -- Mageweave Bandage
  8545, -- Heavy Mageweave Bandage
  2317, -- Dark Leather Tunic
  4252, -- Dark Leather Shoulders
  5958, -- Fine Leather Pants
  8211, -- Wild Leather Vest
  8214, -- Wild Leather Helmet
  15083, -- Wicked Leather Gauntlets
  15094, -- Runic Leather Headband
  2865, -- Rough Bronze Leggings
  3491, -- Heavy Bronze Mace
  3848, -- Big Bronze Knife
  7956, -- Bronze Warhammer
  7920, -- Mithril Plate Pants
  7931, -- Mithril Coif
  17013, -- Dark Iron Leggings
  17014, -- Dark Iron Bracers
  17015, -- Dark Iron Reaver
  17016, -- Dark Iron Destroyer
  19148, -- Dark Iron Helm
  19164, -- Dark Iron Gauntlets
  13856, -- Runecloth Belt
  13863, -- Runecloth Gloves
  13867, -- Runecloth Shoulders
  4321, -- Spider Silk Slippers
  7048, -- Azure Silk Hood
  7058, -- Crimson Silk Vest
  7062, -- Crimson Silk Pantaloons
  9999, -- Black Mageweave Leggings
  10027, -- Black Mageweave Shoulders
  12414, -- Thorium Leggings
  4371, -- Bronze Tube
  4380, -- Big Bronze Bomb
  4382, -- Bronze Framework
  4387, -- Iron Strut
  7071, -- Iron Buckle
  7969, -- Mithril Spurs
  10559, -- Mithril Tube
  10561, -- Mithril Casing
  15994, -- Thorium Widget
  15997, -- Thorium Shells
  16000, -- Thorium Tube
  14227, -- Ironweb Spider Silk
  13310, -- Schematic: Accurate Scope
  20000, -- Schematic: Bloodvine Goggles
  20001, -- Schematic: Bloodvine Lens
  -- Recipes and patterns sold by verified Forever vendors
  3682, -- Recipe: Curiously Tasty Omelet
  3734, -- Recipe: Big Bear Steak
  3735, -- Recipe: Hot Lion Chops
  4609, -- Recipe: Barbecued Buzzard Wing
  5483, -- Recipe: Scorpid Surprise
  5484, -- Recipe: Roasted Kodo Meat
  5486, -- Recipe: Strider Stew
  5488, -- Recipe: Crispy Lizard Tail
  5640, -- Recipe: Rage Potion
  5642, -- Recipe: Free Action Potion
  5643, -- Recipe: Great Rage Potion
  5771, -- Pattern: Red Linen Bag
  5772, -- Pattern: Red Woolen Bag
  5786, -- Pattern: Murloc Scale Belt
  5787, -- Pattern: Murloc Scale Breastplate
  5788, -- Pattern: Thick Murloc Armor
  5789, -- Pattern: Murloc Scale Bracers
  5973, -- Pattern: Barbaric Leggings
  6047, -- Plans: Golden Scale Coif
  6053, -- Recipe: Holy Protection Potion
  6056, -- Recipe: Frost Protection Potion
  6270, -- Pattern: Blue Linen Vest
  6272, -- Pattern: Blue Linen Robe
  6274, -- Pattern: Blue Overalls
  6275, -- Pattern: Greater Adept's Robe
  6330, -- Recipe: Bristle Whisker Catfish
  6342, -- Formula: Enchant Chest - Minor Intellect
  6349, -- Formula: Enchant 2H Weapon - Lesser Intellect
  6368, -- Recipe: Rainbow Fin Albacore
  6369, -- Recipe: Rockscale Cod
  6377, -- Formula: Enchant Boots - Minor Agility
  6401, -- Pattern: Dark Silk Shirt
  6474, -- Pattern: Deviate Scale Cloak
  6475, -- Pattern: Deviate Scale Gloves
  6892, -- Recipe: Smoked Bear Meat
  7087, -- Pattern: Crimson Silk Cloak
  7088, -- Pattern: Crimson Silk Robe
  7114, -- Pattern: Azure Silk Gloves
  7362, -- Pattern: Earthen Leather Shoulders
  7451, -- Pattern: Green Whelp Bracers
  7560, -- Schematic: Gnomish Universal Remote
  7561, -- Schematic: Goblin Jumper Cables
  7995, -- Plans: Mithril Plate Bracers
  9301, -- Recipe: Elixir of Shadow Power
  9302, -- Recipe: Ghost Dye
  9303, -- Recipe: Philosopher's Stone
  9304, -- Recipe: Transmute Iron to Gold
  9305, -- Recipe: Transmute Mithril to Truesilver
  10311, -- Pattern: Orange Martial Shirt
  10314, -- Pattern: Lavender Mageweave Shirt
  10317, -- Pattern: Pink Mageweave Shirt
  10321, -- Pattern: Tuxedo Shirt
  10323, -- Pattern: Tuxedo Pants
  10325, -- Pattern: White Wedding Dress
  10326, -- Pattern: Tuxedo Jacket
  10602, -- Schematic: Deadly Scope
  10858, -- Plans: Solid Iron Maul
  11163, -- Formula: Enchant Bracer - Lesser Deflection
  12162, -- Plans: Hardened Iron Shortsword
  12226, -- Recipe: Crispy Bat Wing
  12227, -- Recipe: Lean Wolf Steak
  12229, -- Recipe: Hot Wolf Ribs
  12231, -- Recipe: Jungle Stew
  12232, -- Recipe: Carrion Surprise
  12233, -- Recipe: Mystery Stew
  12240, -- Recipe: Heavy Kodo Stew
  12958, -- Recipe: Transmute Arcanite
  13308, -- Schematic: Ice Deflector
  13309, -- Schematic: Lovingly Crafted Boomstick
  13477, -- Recipe: Superior Mana Potion

  13942, -- Recipe: Grilled Squid
  13946, -- Recipe: Poached Sunscale Salmon
  13947, -- Recipe: Lobster Stew
  13948, -- Recipe: Mightfish Steak
  13949, -- Recipe: Baked Salmon
  14469, -- Pattern: Runecloth Robe
  14472, -- Pattern: Runecloth Cloak
  14481, -- Pattern: Runecloth Gloves
  14483, -- Pattern: Felcloth Pants
  14488, -- Pattern: Runecloth Boots
  14526, -- Pattern: Mooncloth
  14630, -- Pattern: Enchanter's Cowl
  15724, -- Pattern: Heavy Scorpid Bracers
  15725, -- Pattern: Wicked Leather Gauntlets
  15740, -- Pattern: Frostsaber Boots
  15756, -- Pattern: Runic Leather Headband
  15762, -- Pattern: Heavy Scorpid Helm
  16041, -- Schematic: Thorium Grenade
  16042, -- Schematic: Thorium Widget
  16046, -- Schematic: Masterwork Target Dummy
  16047, -- Schematic: Thorium Tube
  16050, -- Schematic: Delicate Arcanite Converter
  16110, -- Recipe: Monster Omelet
  16111, -- Recipe: Spiced Chili Crab
  16217, -- Formula: Enchant Shield - Greater Stamina
  16243, -- Formula: Runed Arcanite Rod
  16767, -- Recipe: Undermine Clam Chowder
  17062, -- Recipe: Mithril Head Trout
  -- More recipes and patterns verified in Forever guides
  8385, -- Pattern: Turtle Scale Gloves
  8395, -- Pattern: Tough Scorpid Breastplate
  8398, -- Pattern: Tough Scorpid Gloves
  8404, -- Pattern: Wild Leather Vest
  8405, -- Pattern: Wild Leather Helmet
  14504, -- Pattern: Runecloth Shoulders
  14505, -- Pattern: Wizardweave Turban

  12697, -- Plans: Radiant Boots

  12704, -- Plans: Thorium Leggings
  12713, -- Plans: Radiant Leggings

  13941, -- Recipe: Filet of Redgill
  20013, -- Recipe: Living Action Potion
  16051, -- Schematic: Thorium Shells
}
