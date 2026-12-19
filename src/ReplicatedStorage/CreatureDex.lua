local Dex = {}

Dex.Creatures = {
    Spriglet = {DisplayName="Spriglet", Element="Leaf", MaxHP=34, Attack=9, Defense=7, Color=Color3.fromRGB(91,190,105), Accent=Color3.fromRGB(224,245,142), Description="A curious seedling that stores sunlight in its leafy ears."},
    Cindercub = {DisplayName="Cindercub", Element="Ember", MaxHP=30, Attack=11, Defense=5, Color=Color3.fromRGB(235,112,67), Accent=Color3.fromRGB(255,205,105), Description="A playful cub whose warm paws leave tiny glowing prints."},
    Brookit = {DisplayName="Brookit", Element="Water", MaxHP=38, Attack=8, Defense=8, Color=Color3.fromRGB(79,159,218), Accent=Color3.fromRGB(183,232,246), Description="A gentle river sprite with a bright, flowing crest."},
    Mossnail = {DisplayName="Mossnail", Element="Leaf", MaxHP=27, Attack=7, Defense=8, Color=Color3.fromRGB(132,170,92), Accent=Color3.fromRGB(218,203,126), Description="A tiny wanderer carrying a garden on its shell."},
    Zephyroo = {DisplayName="Zephyroo", Element="Wind", MaxHP=32, Attack=9, Defense=6, Color=Color3.fromRGB(165,177,225), Accent=Color3.fromRGB(242,238,205), Description="A swift meadow hopper that rides the smallest breeze."}
}
Dex.Moves = {
    ["Leaf Flick"]={Power=9,Element="Leaf",Kind="projectile"},
    ["Cinder Pop"]={Power=11,Element="Ember",Kind="projectile"},
    ["Bubble Rush"]={Power=9,Element="Water",Kind="projectile"},
    ["Bramble Bump"]={Power=8,Element="Leaf",Kind="dash"},
    ["Tide Tap"]={Power=8,Element="Water",Kind="dash"},
    ["Gust Skip"]={Power=10,Element="Wind",Kind="dash"}
}
Dex.StarterMoves = {
    Spriglet={"Leaf Flick","Bramble Bump"},
    Cindercub={"Cinder Pop","Gust Skip"},
    Brookit={"Bubble Rush","Tide Tap"}
}
Dex.WildMoves={"Leaf Flick","Cinder Pop","Bubble Rush"}
return Dex
