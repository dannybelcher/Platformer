extends Node2D
class_name Character

signal animation_finished(anim: String)
signal animation_started(anim: String)

@onready var shield = $sprites/Shield
@onready var back = $sprites/Back
@onready var body = $sprites/Body
@onready var armor = $sprites/Armor
@onready var head = $sprites/Head
@onready var ears = $sprites/Ears
@onready var mask = $sprites/Mask
@onready var hair = $sprites/Hair
@onready var eyes = $sprites/Eyes
@onready var helmet = $sprites/Helmet
@onready var arms = $sprites/Arms
@onready var bracers = $sprites/Bracers
@onready var weapon = $sprites/Weapon
@onready var sprites = $sprites
@onready var animation_player = $AnimationPlayer
@onready var attack_animation_player = $AttackAnimationPlayer
@onready var attack_sprites = $AttackSprites
@onready var a_weapon = $AttackSprites/Weapon
@onready var a_arms = $AttackSprites/Arms
@onready var a_bracers = $AttackSprites/Bracers

@export_enum(
"DarkElf",
"Demigod",
"Elf",
"FireLizard",
"Furry",
"Goblin",
"Human",
"HumanShadow",
"Lizard",
"Merman",
"Orc",
"Skeleton",
"Vampire",
"Werewolf",
"ZombieA",
"ZombieB",
) var character_type: String = "Human"
 
@export_enum(
"None",
"res://character sprites/Hair/Hair1.png",
"res://character sprites/Hair/Hair2.png",
"res://character sprites/Hair/Hair3.png",
"res://character sprites/Hair/Hair4.png",
"res://character sprites/Hair/Hair5.png",
"res://character sprites/Hair/Hair6.png",
"res://character sprites/Hair/Hair7.png",
"res://character sprites/Hair/Hair8.png",
"res://character sprites/Hair/Hair9.png",
"res://character sprites/Hair/Hair10.png",
"res://character sprites/Hair/Hair11.png",
"res://character sprites/Hair/Hair12.png",
"res://character sprites/Hair/Hair13.png",
"res://character sprites/Hair/Hair14.png",
"res://character sprites/Hair/Hair15.png",
) var hair_type: String = "None"

@export_enum(
"None",
"res://character sprites/Back/BackSword.png",
"res://character sprites/Back/Cape.png",
"res://character sprites/Back/LargeBackpack.png",
"res://character sprites/Back/LeatherQuiver.png",
"res://character sprites/Back/SmallBackpack.png"
) var back_type: String = "None"

@export_enum(
"None",
"res://character sprites/Armor/ArcherTunic.png",
"res://character sprites/Armor/BanditTunic.png",
"res://character sprites/Armor/BlueKnight.png",
"res://character sprites/Armor/BlueWizardTunic.png",
"res://character sprites/Armor/CaptainArmor.png",
"res://character sprites/Armor/Chief.png",
"res://character sprites/Armor/ChumDoctorTunic.png",
"res://character sprites/Armor/ClericRobe.png",
"res://character sprites/Armor/DemigodArmour.png",
"res://character sprites/Armor/DruidRobe.png",
"res://character sprites/Armor/ElfTunic.png",
"res://character sprites/Armor/Executioner.png",
"res://character sprites/Armor/FarmerClothes.png",
"res://character sprites/Armor/FemaleOutfit.png",
"res://character sprites/Armor/FemaleSwimmingSuit.png",
"res://character sprites/Armor/FireWizardRobe.png",
"res://character sprites/Armor/GuardianTunic.png",
"res://character sprites/Armor/HeavyKnightArmor.png",
"res://character sprites/Armor/HolowKnight.png",
"res://character sprites/Armor/HornsKnight.png",
"res://character sprites/Armor/IronKnight.png",
"res://character sprites/Armor/LegionaryArmor.png",
"res://character sprites/Armor/MilitiamanArmor.png",
"res://character sprites/Armor/MinerArmour.png",
"res://character sprites/Armor/MonkRobe.png",
"res://character sprites/Armor/MusketeerTunic.png",
"res://character sprites/Armor/NecromancerRobe.png",
"res://character sprites/Armor/NinjaTunic.png",
"res://character sprites/Armor/Overalls.png",
"res://character sprites/Armor/PilotArmor.png",
"res://character sprites/Armor/PirateCostume.png",
"res://character sprites/Armor/PirateRobe.png",
"res://character sprites/Armor/Samurai.png",
"res://character sprites/Armor/ThiefTunic.png",
"res://character sprites/Armor/TravelerTunic.png",
	) var armor_type: String = "None"

@export_enum(
"None",
"res://character sprites/Mask/AnimeMask.png",
"res://character sprites/Mask/BanditMask.png",
"res://character sprites/Mask/BlackMask.png",
"res://character sprites/Mask/ChumMask.png",
"res://character sprites/Mask/DarkMask.png",
"res://character sprites/Mask/IronMask.png",
"res://character sprites/Mask/Shadow.png",
"res://character sprites/Mask/SuperMask.png",
) var mask_type: String = "None"

@export_enum(
"None",
"res://character sprites/Helmet/ArcherHood.png",
"res://character sprites/Helmet/BanditBandana.png",
"res://character sprites/Helmet/BanditPatch [ShowEars].png",
"res://character sprites/Helmet/BlueKnightHelmet.png",
"res://character sprites/Helmet/BlueWizzardHat.png",
"res://character sprites/Helmet/CaptainHelmet.png",
"res://character sprites/Helmet/ChiefHat [ShowEars].png",
"res://character sprites/Helmet/ChumDoctorHelmet.png",
"res://character sprites/Helmet/ClericHood.png",
"res://character sprites/Helmet/DruidHelmet.png",
"res://character sprites/Helmet/ExecutionerHood.png",
"res://character sprites/Helmet/FireWizardHood.png",
"res://character sprites/Helmet/GuardianHelmet.png",
"res://character sprites/Helmet/HeavyKnightHelmet.png",
"res://character sprites/Helmet/HolowKnightHelmet.png",
"res://character sprites/Helmet/HornsHelmet.png",
"res://character sprites/Helmet/HornsKnightHelmet.png",
"res://character sprites/Helmet/IronKnightHelmet.png",
"res://character sprites/Helmet/LegionaryHelmet.png",
"res://character sprites/Helmet/MilitiamanHelmet.png",
"res://character sprites/Helmet/MinerHelment.png",
"res://character sprites/Helmet/MusketeerHat [ShowEars].png",
"res://character sprites/Helmet/NecromancerHood.png",
"res://character sprites/Helmet/NinjaMask.png",
"res://character sprites/Helmet/PilotHelment.png",
"res://character sprites/Helmet/PirateBandana [ShowEars].png",
"res://character sprites/Helmet/PirateHelmet [ShowEars].png",
"res://character sprites/Helmet/SamuraiHelmet.png",
"res://character sprites/Helmet/ThiefHood.png",
"res://character sprites/Helmet/VikingHelmet.png",
) var helmet_type: String = "None"

@export_enum(
"None",
"res://character sprites/Bracers/ArcherTunic.png",
"res://character sprites/Bracers/BlueKnight.png",
"res://character sprites/Bracers/BlueWizardTunic.png",
"res://character sprites/Bracers/CaptainArmor.png",
"res://character sprites/Bracers/Chief.png",
"res://character sprites/Bracers/ChumDoctorTunic.png",
"res://character sprites/Bracers/ClericRobe.png",
"res://character sprites/Bracers/DemigodArmour.png",
"res://character sprites/Bracers/DruidRobe.png",
"res://character sprites/Bracers/Executioner.png",
"res://character sprites/Bracers/FireWizardRobe.png",
"res://character sprites/Bracers/GuardianTunic.png",
"res://character sprites/Bracers/HeavyKnightArmor.png",
"res://character sprites/Bracers/HolowKnight.png",
"res://character sprites/Bracers/HornsKnight.png",
"res://character sprites/Bracers/IronKnight.png",
"res://character sprites/Bracers/LegionaryArmor.png",
"res://character sprites/Bracers/MilitiamanArmor.png",
"res://character sprites/Bracers/MonkRobe.png",
"res://character sprites/Bracers/MusketeerTunic.png",
"res://character sprites/Bracers/NecromancerRobe.png",
"res://character sprites/Bracers/NinjaTunic.png",
"res://character sprites/Bracers/PilotArmor.png",
"res://character sprites/Bracers/PirateRobe.png",
"res://character sprites/Bracers/Samurai.png",
"res://character sprites/Bracers/ThiefTunic.png",
) var bracers_type: String = "None"

@export_enum(
"None",
"res://character sprites/Weapon/AmurWand.png",
"res://character sprites/Weapon/ArchStaff.png",
"res://character sprites/Weapon/AssaultSword.png",
"res://character sprites/Weapon/Axe.png",
"res://character sprites/Weapon/BastardSword.png",
"res://character sprites/Weapon/BattleAxe.png",
"res://character sprites/Weapon/BattleBow.png",
"res://character sprites/Weapon/BattleHammer.png",
"res://character sprites/Weapon/BishopStaff.png",
"res://character sprites/Weapon/BlacksmithHammer.png",
"res://character sprites/Weapon/Blade.png",
"res://character sprites/Weapon/BlueStick.png",
"res://character sprites/Weapon/BlueWand.png",
"res://character sprites/Weapon/Bow.png",
"res://character sprites/Weapon/Branch.png",
"res://character sprites/Weapon/Broadsword.png",
"res://character sprites/Weapon/Butcher.png",
"res://character sprites/Weapon/CrystalWand.png",
"res://character sprites/Weapon/CurveBranch.png",
"res://character sprites/Weapon/CurvedBow.png",
"res://character sprites/Weapon/Cutlass.png",
"res://character sprites/Weapon/Dagger.png",
"res://character sprites/Weapon/DeathScythe.png",
"res://character sprites/Weapon/ElderStaff.png",
"res://character sprites/Weapon/Epee.png",
"res://character sprites/Weapon/Executioner.png",
"res://character sprites/Weapon/FireWand.png",
"res://character sprites/Weapon/FlameStaff.png",
"res://character sprites/Weapon/Fork.png",
"res://character sprites/Weapon/GiantBlade.png",
"res://character sprites/Weapon/GiantSword.png",
"res://character sprites/Weapon/GoldenSkepter.png",
"res://character sprites/Weapon/GoldenSkullWand.png",
"res://character sprites/Weapon/Greataxe.png",
"res://character sprites/Weapon/GreatHammer.png",
"res://character sprites/Weapon/Greatsword.png",
"res://character sprites/Weapon/GreenWand.png",
"res://character sprites/Weapon/GuardianHalberd.png",
"res://character sprites/Weapon/Halberd.png",
"res://character sprites/Weapon/Hammer.png",
"res://character sprites/Weapon/HermitStaff.png",
"res://character sprites/Weapon/HunterKnife.png",
"res://character sprites/Weapon/IronSword.png",
"res://character sprites/Weapon/Katana.png",
"res://character sprites/Weapon/KitchenAxe.png",
"res://character sprites/Weapon/Knife.png",
"res://character sprites/Weapon/Lance.png",
"res://character sprites/Weapon/LargePickaxe.png",
"res://character sprites/Weapon/LargeScythe.png",
"res://character sprites/Weapon/LongBow.png",
"res://character sprites/Weapon/LongKatana.png",
"res://character sprites/Weapon/Longsword.png",
"res://character sprites/Weapon/Mace.png",
"res://character sprites/Weapon/MagicWand.png",
"res://character sprites/Weapon/MarderDagger.png",
"res://character sprites/Weapon/MasterGreataxe.png",
"res://character sprites/Weapon/MasterWand.png",
"res://character sprites/Weapon/Morgenstern.png",
"res://character sprites/Weapon/NatureWand.png",
"res://character sprites/Weapon/NecromancerStaff.png",
"res://character sprites/Weapon/Pan.png",
"res://character sprites/Weapon/Pickaxe.png",
"res://character sprites/Weapon/Pitchfork.png",
"res://character sprites/Weapon/PriestWand.png",
"res://character sprites/Weapon/Rake.png",
"res://character sprites/Weapon/RedKatana.png",
"res://character sprites/Weapon/RedStick.png",
"res://character sprites/Weapon/RedWand.png",
"res://character sprites/Weapon/RoundMace.png",
"res://character sprites/Weapon/RoyalLongsword.png",
"res://character sprites/Weapon/RustedHammer.png",
"res://character sprites/Weapon/RustedPickaxe.png",
"res://character sprites/Weapon/RustedShortSword.png",
"res://character sprites/Weapon/RustedShovel.png",
"res://character sprites/Weapon/Saber.png",
"res://character sprites/Weapon/Scythe.png",
"res://character sprites/Weapon/Shestoper.png",
"res://character sprites/Weapon/ShortBow.png",
"res://character sprites/Weapon/ShortDagger.png",
"res://character sprites/Weapon/Sickle.png",
"res://character sprites/Weapon/SkullWand.png",
"res://character sprites/Weapon/SmallAxe.png",
"res://character sprites/Weapon/SmallPitchfork.png",
"res://character sprites/Weapon/SpikedClub.png",
"res://character sprites/Weapon/Stick.png",
"res://character sprites/Weapon/StormStaff.png",
"res://character sprites/Weapon/Sword.png",
"res://character sprites/Weapon/Tanto.png",
"res://character sprites/Weapon/WaterWand.png",
"res://character sprites/Weapon/WideDagger.png",
"res://character sprites/Weapon/WoodcutterAxe.png",
) var weapon_type: String = "None"


@export_enum(
"None",
"res://character sprites/Shield/AncientGreatShield.png",
"res://character sprites/Shield/BlueShield.png",
"res://character sprites/Shield/BrassRoundShield.png",
"res://character sprites/Shield/CrusaderShield.png",
"res://character sprites/Shield/Dreadnought.png",
"res://character sprites/Shield/GoldenEagle.png",
"res://character sprites/Shield/GuardianShield.png",
"res://character sprites/Shield/IronBuckler.png",
"res://character sprites/Shield/KnightShield.png",
"res://character sprites/Shield/LegionShield.png",
"res://character sprites/Shield/RoyalGreatShield.png",
"res://character sprites/Shield/SteelShield.png",
"res://character sprites/Shield/TowerShield.png",
"res://character sprites/Shield/WoodenBuckler.png",
) var shield_type: String = "None"

func _ready():
	set_character_type(character_type)
	set_hair_type(hair_type)
	set_back_type(back_type)
	set_armor_type(armor_type)
	set_mask_type(mask_type)
	set_helmet_type(helmet_type)
	set_bracers_type(bracers_type)
	set_shield_type(shield_type)
	set_weapon_type(weapon_type)
	
func set_character_type(t):
	body.texture = load("res://character sprites/body/" + t + ".png")
	ears.texture = load("res://character sprites/ears/" + t + ".png")
	eyes.texture = load("res://character sprites/eyes/" + t + ".png")
	head.texture = load("res://character sprites/head/" + t + ".png")
	arms.texture = load("res://character sprites/arms/" + t + ".png")
	a_arms.texture = load("res://character sprites/arms/" + t + ".png")

func set_hair_type(t):
	hair.texture = load(t)
func set_back_type(t):
	back.texture = load(t)
func set_armor_type(t):
	armor.texture = load(t)
func set_mask_type(t):
	mask.texture = load(t)
func set_helmet_type(t):
	helmet.texture = load(t)
func set_bracers_type(t):
	bracers.texture = load(t)
	a_bracers.texture = load(t)
func set_shield_type(t):
	shield.texture = load(t)
func set_weapon_type(t):
	weapon.texture = load(t)
	a_weapon.texture = load(t)


func _on_attack_animation_player_animation_finished(anim_name):
	if anim_name.contains("attack"):
		if weapon: weapon.visible = true
		if arms: arms.visible = true
		if bracers: bracers.visible = true
		
		if a_weapon: a_weapon.visible = false
		if a_arms: a_arms.visible = false
		if a_bracers: a_bracers.visible = false

func _on_animation_player_animation_finished(anim_name):
	if anim_name.contains("attack"):
		if weapon: weapon.visible = true
		if arms: arms.visible = true
		if bracers: bracers.visible = true
		
		if a_weapon: a_weapon.visible = false
		if a_arms: a_arms.visible = false
		if a_bracers: a_bracers.visible = false

func _on_attack_animation_player_animation_started(anim_name):
	if anim_name.contains("attack"):
		if weapon: weapon.visible = false
		if arms: arms.visible = false
		if bracers: bracers.visible = false
		
		if a_weapon: a_weapon.visible = true
		if a_arms: a_arms.visible = true
		if a_bracers: a_bracers.visible = true

func _on_animation_player_animation_started(anim_name):
	if anim_name.contains("attack"):
		if weapon: weapon.visible = false
		if arms: arms.visible = false
		if bracers: bracers.visible = false
		
		if a_weapon: a_weapon.visible = true
		if a_arms: a_arms.visible = true
		if a_bracers: a_bracers.visible = true
