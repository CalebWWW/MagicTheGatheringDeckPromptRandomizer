/// @description Init

randomize()
depth = -100000

current_i = -1
angle = - 45
angle_increase = .1

rerolls = 5

all_seen_numbers = []

all_conditions_title = []
all_conditions_text = []
all_conditions_images = []

forced_card_one = []
forced_card_two = []

curr_title_text = ""
curr_description_text = ""

can_checkboxes_be_clicked = true

req_card_art = true
req_rule_breaking = true
req_sets = true
req_card_elements = true
req_hard_deck_crafting = true
all_requirements = [[req_card_art, "Card Art"], [req_sets, "Sets"], [req_card_elements, "Card Elements"], [req_hard_deck_crafting, "Deck Building"], [req_hard_deck_crafting, "Expert"], [req_hard_deck_crafting, "Easy"], [req_rule_breaking, "Rule Breaking"]]
all_checkboxes = []

availible_to_all = [spr_lichestomb, spr_desert, spr_scavanger_grounds, spr_ichor_wellspring, spr_alchemist_vial, spr_resurrection_orb, spr_armillary_sphere, spr_ornithopter, spr_shimmer_myr, spr_wellspring, spr_inventors_fair, spr_burnished, spr_rogue, spr_phyrexian_revoker, spr_palladium, spr_lavaspur, spr_fodder, spr_field_of_the_dead, spr_evolving_wilds, spr_the_one_ring, spr_solemn, spr_wurmcoil, spr_ensnaring_bridge, spr_chromatic_lantern, spr_lightning_greaves, spr_ultima_weapon, spr_briber_s_purse, spr_herbal_poultice, spr_sculpting_steel, spr_inner_sun, spr_sculpting_steel, spr_city_of_ass, spr_adventurereinn, spr_lantern3, spr_lantern, spr_lantern_2, spr_fortify_2, spr_compass_gnomes, spr_darksteel_citadel, spr_maze_endze_s_end]

var i = 0
all_conditions_title[i] = "This is good news, we can finally be bees"
all_conditions_images[i] = spr_bugs_mark
all_conditions_text[i] = "The only creature types that are allowed in your deck are Pests, Leeches, or Insects. You can not play any card that costs over 10$."
forced_card_one[i] = [spr_atatrack, spr_virus_bug, spr_toxic_bug, spr_saberants, spr_mothman, spr_luminous_broodmoth, spr_baneofliving, spr_scute_mob, spr_monstrous_leech, spr_scute_swarm]
forced_card_two[i] = [spr_alabaster_leech, spr_invader_parasite, spr_broodmother, spr_curse_of_leeches, spr_scarab_swarm]
requirements[i] = ["Card Elements", "Easy"]

i++
all_conditions_title[i] = "Look at your man"
all_conditions_images[i] = spr_old_spice
all_conditions_text[i] = "You are only allowed to have card art in your deck that contains at least 1 shirtless man on it"
forced_card_one[i] = [spr_bearscape, spr_bloodlust_inciter, spr_forbid, spr_frontline_strategist, spr_ian, spr_ajani, spr_boorish]
forced_card_two[i] = [spr_thebrute, spr_muscleburst, spr_desperate_gambit, spr_fevered_strength, spr_vampire, spr_ancient_wood]
requirements[i] = ["Card Art", "Easy"]

i++
all_conditions_title[i] = "Diversity"
all_conditions_images[i] = spr_diversity
all_conditions_text[i] = "You can have no repeat subtypes in your deck except repeat cards to a max of 2 copies (excluding basic lands). Cards with no subtype can not be included in your deck"
forced_card_one[i] = [spr_mj, spr_sonic_the_hedgehog, spr_angel, spr_bloodlust_inciter, spr_human_knight, spr_angel, spr_ctan, spr_rat_ninja, spr_ian, spr_elf_scout, spr_vedalken_artificer, spr_shapeshifter, spr_walrus, spr_lhurgoyf, spr_monkey, spr_bird_beast, spr_GoblinSnowman, spr_componet_collector, spr_cantivore, spr_cosmogoyf, spr_magnivore, spr_cognivore, spr_woodelemental]
forced_card_two[i] = [spr_adventure, spr_arcane, spr_arcane_2, spr_bitterblossom, spr_bobblehead, spr_bolas, spr_cartouche, spr_case, spr_case_2, spr_curse, spr_equipment, spr_fortify, spr_lesson, spr_saga, spr_seige, spr_tarfire, spr_trap]
requirements[i] = ["Expert", "Card Elements"]

i++
all_conditions_title[i] = "Perfectly Balanced"
all_conditions_images[i] = spr_perfectly_balanced_thanos
all_conditions_text[i] = "Your deck must have an equal number of (creatures and planeswalkers), instants, sorceries, and enchantments"
forced_card_one[i] = [spr_aetherspouts, spr_inkshield, spr_deathspore, spr_high_seas, spr_spell_seeker, spr_saporling_symbiosis, spr_wheel_of_fortune, spr_EarlOfSquirrel, spr_siege_rhino]
forced_card_two[i] = [spr_aura_of_silence, spr_aura_shards, spr_blazing_crescendo, spr_buoyancy, spr_krosan_grip, spr_rusted_relic, spr_spell_seeker, spr_manabarbs, spr_cultivate]
requirements[i] = ["Deck Building"]

i++
all_conditions_title[i] = "Pauper"
all_conditions_images[i] = spr_pauper
all_conditions_text[i] = "Your cards must all be common rarity"
forced_card_one[i] = [spr_ambush_viper, spr_dispel, spr_evolving_wilds, spr_fume_spitter, spr_gravepurge, spr_cast_into_the_fire, spr_birchlore_rangers, spr_duress, spr_crack_the_earth]
forced_card_two[i] = [spr_hunger_of_the_howlpack, spr_mortis_dog, spr_nettle_drone, spr_serum_visions, spr_syvok_lifestaff, spr_suplex]
requirements[i] = ["Deck Building"]

i++
all_conditions_title[i] = "Escalation"
all_conditions_images[i] = spr_now_i_know
all_conditions_text[i] = "For each unique card in your deck, there can not be another unique card with that mana value (excluding lands). The cards bellow are excluded from the count."
forced_card_one[i] = [spr_therack, spr_cursed_rack, spr_altar_of_dementia, spr_counterspell, spr_foundry, spr_kappa_cannoneer, spr_krenko, spr_tallyman_of_nurgle, spr_pirate, spr_MadameWebClairvoyant]
forced_card_two[i] = [spr_battlesphere, spr_cosmos_elixir, spr_ichorclaw, spr_myr_welder, spr_ramen, spr_bruna, spr__exotic_pets, spr_boros_recruit, spr_mechagodzilla]
requirements[i] = ["Card Elements", "Deck Building", "Expert"]

i++
all_conditions_title[i] = "A little richer"
all_conditions_images[i] = spr_Morshu
all_conditions_text[i] = "Your deck must cost under 20$"
forced_card_one[i] = [spr_sonic_the_hedgehog, spr_horn_of_gondor, spr_angel, spr_edgar_king, spr_cleopatra, spr_hound_tamer]
forced_card_two[i] = [spr_breeding_pool_land, spr_numbus_maze_land, spr_spirebluff_canal_land, spr_raugrin_land, spr_rejuvinating_springs, spr_minas_tirith, spr_minesofmoria, spr_hall_of_the_bandit_lord_land, spr_lindblum_industrial, spr_gold_saucer, spr_raging_ravine]
requirements[i] = ["Deck Building"]

i++
all_conditions_title[i] = "Alphabet Soup"
all_conditions_images[i] = spr_alphabet_soup
all_conditions_text[i] = "Every unique card in your deck must start with a different letter.You can only play two copies of each card (both rules exclude basic lands)"
forced_card_one[i] = [spr_zendikar, spr_abyssal, spr_sonic_the_hedgehog, spr_horn_of_gondor, spr_therack, spr_cursed_rack, spr_altar_of_dementia, spr_counterspell, spr_herald, spr_kappa_cannoneer, spr_krenko, spr_eggman, spr_laezel]
forced_card_two[i] = [spr_cosmogoyf, spr_minas_tirith, spr_patrick_star, spr_foundry, spr_great_unclean_one, spr_tallyman_of_nurgle, spr_gor, spr__voidslime, spr_yamazaki, spr_nissa, spr_Awaken_the_Ancient, spr_boros_recruit]
requirements[i] = ["Deck Building"]

i++
all_conditions_title[i] = "Happy Boys"
all_conditions_images[i] = spr_smile
all_conditions_text[i] = "All art in your deck must include someone smiling on it (excluding lands)"
forced_card_one[i] = [spr_sonic_the_hedgehog, spr_neegen, spr_smiling_flood, spr_pinkie_pie, spr_paradise_mantle, spr_moogle, spr_radagast, spr_beholder, spr_astarian, spr_heaven_sent, spr_tailsman, spr_cleopatra]
forced_card_two[i] = [spr_atog, spr_atogato, spr_abyssal_hunter, spr_bog_raiders, spr_goblin_surprise, spr_goblin_racketeer, spr_goblin_lacky, spr_hound_tamer, spr_obsessive]
requirements[i] = ["Card Art", "Easy"]

i++
all_conditions_title[i] = "Big Brain"
all_conditions_images[i] = spr_teamwork
all_conditions_text[i] = "You can not win by setting an opponets life to zero"
forced_card_one[i] = [spr_twenty_toed_toad, spr_nine_lives, spr_near_death_experience, spr_VeneratedRotpriest, spr_mayael_s_aria, spr_hedron_alignment, spr_mortal_combat, spr_test_of_endurance, spr_jace, spr_atemis, spr_biovisionary, spr_azors, spr_chance_encounter, spr_mechanized_production]
forced_card_two[i] = [spr_ghitu, spr_glimpse, spr_helix_pinnacle, spr_hellkite_tyrant, spr_epic_striggle, spr_leveler, spr_coalition, spr_darksteel, spr_deck_of_many, spr_nicol_bolas, dpr_vorpal_sword]
requirements[i] = ["Card Elements"]

i++
all_conditions_title[i] = "For Honor"
all_conditions_images[i] = spr_for_honor599
all_conditions_text[i] = "You can only field creatures with the Knight, Samurai, and (Berserker/Barbarian) keywords or a knight, samurai, or viking in the card art (excluding lands)"
forced_card_one[i] = [spr__kwende_pride_of_femeref, spr_arthur_marigold_knight, spr_celes_rune_knight, spr_wulfgar_of_icewind_dale, spr_godo_bandit_warlord, spr_shanid_sleepers_scourge]
forced_card_two[i] = [spr_Reinforced_Ronin, spr_alaborn_cavalier, spr_Battle_Mad_Ronin, spr_Fumiko_the_Lowblood, spr_Hand_of_Cruelty, spr_karlach_fury_of_avernus, spr_Life_of_Toshiro_Umezawa]
requirements[i] = ["Card Elements", "Card Art", "Easy"]

i++
all_conditions_title[i] = "We love casting spells"
all_conditions_images[i] = spr_shadow_wizard
all_conditions_text[i] = "You can not have any creature/planeswalker cards in your deck."
forced_card_one[i] = [spr_inkshield, spr_mortify, spr_ExecutionersSwing, spr_beast_within, spr_dromaka, spr_DemonicTutor, spr_mortify, spr_damn, spr_life_loam]
forced_card_two[i] = [spr_DamningVerdict, spr_fairie, spr_garden, spr_genesis, spr_sevinne, spr_Slime, spr_twilight, spr_viel, spr_zombies, spr_sylvan_awakening, spr_treetop, spr_march_from_black_gate]
requirements[i] = ["Deck Building", "Easy"]

i++
all_conditions_title[i] = "Tiny Commander"
all_conditions_images[i] = spr_bigdeck
all_conditions_text[i] = "Your deck must be a commander deck. The left-most card is your commander"
forced_card_one[i] = [spr_abbadon, spr_chocobo, spr_admiral, spr_muldultha, spr_olmath, spr_magnus, spr_etali, spr_captain_ngh, spr_sythis, spr_silveroverlord, spr_oloro, spr_cat, spr_kraven, spr_godzilla, spr_gishath, spr_experiance_counters, spr_dryad]
forced_card_two[i] = [spr_sol_ring, spr_Mox_Jet, spr_mox_opal, spr_mox_emerald, spr_mana_crypt]
requirements[i] = ["Rule Breaking"]

i++
all_conditions_title[i] = "Monotonous"
all_conditions_images[i] = spr_austin_powers_movie
all_conditions_text[i] = "All non-land and non-artifact (non-creature) cards in your deck must share an ability keyword (I.E. Lifelink, Cycling, Flashback, etc) with all of the cards below"
forced_card_one[i] = [spr_burst_lightning, spr_cycling, spr_cascade, spr_divine_reckoning, spr_fiendslayer, spr_notion_rain, spr_rebound, spr_spectral_sailer, spr_tor_wauki, spr_toski, spr_opt, spr_exploit, spr_megamorph, spr_mutate, spr_sicarian_infiltrator, spr_rot_curse, spr_rosa_resolute_white_mage]
forced_card_two[i] = [spr_warkite_marauder, spr_aerith, spr_car, spr_kitesail, spr_opaleye, spr_amass, spr_gandalf, spr_wall, spr_clowncar, spr_noise_marine, spr_pack_tactics, spr_guldraz, spr_devoid, spr_space_ship_3]
requirements[i] = ["Card Elements", "Easy"]

i++
all_conditions_title[i] = "Equal Footing"
all_conditions_images[i] = spr_weezer
all_conditions_text[i] = "Your deck must contain at least 4 copies of an (non-saga) enchantment, saga, creature, planeswalker, artifact, instant, sorcery, and of a battle (can be the same card or unique cards)"
forced_card_one[i] = [spr_invasion_of_alara, spr_invasion_of_gobkham, spr_invasion_of_kamigawa, spr_invasion_of_segovia, spr_invasion_of_tolvada]
forced_card_two[i] = [spr_nissa, spr_teferi, spr_ajani, spr_all_that_glitters, spr__voidslime, spr_tallyman_of_nurgle, spr_nicol_bolas, spr_hope, spr_ensoul_artifcat, spr_Guardians_of_Oboro, spr_Glimpse_the_Unthinkable_borderless_2X2_672, spr_spaceship_manacolor]
requirements[i] = ["Deck Building", "Easy"]

i++
all_conditions_title[i] = "Tribal"
all_conditions_images[i] = spr_monkeys_together
all_conditions_text[i] = "Your deck must contain 20 or more creatures. They all must contain 1 of the below creature types in it's subtype"
forced_card_one[i] = [spr_abbeymatron, spr_druid, spr_bird, spr_boar, spr_racoon, spr_scarecrow, spr_squirrel, spr_wierd, sr_apes, spr_phinx, spr_beast, spr_centaur, spr_elephant, spr_tyranid, spr_djinn, spr_spirit]
forced_card_two[i] = [spr_turtle, spr_forestbear, spr_crab, spr_homarid, spr_terravore, spr_hag, spr_egg, spr_golemn, spr_worst_card_2, spr_whale, spr_mouse, spr_thrull_2, spr_jellyfish, spr_cyclops, spr_idol_of_false_gods]
requirements[i] = ["Card Elements"]

i++
all_conditions_title[i] = "The Good Old Days"
all_conditions_images[i] = spr_worst_set_png
all_conditions_text[i] = "You can only play cards from the same set. Your set must be one of the first two cards"
forced_card_one[i] = [spr_history_of_benalia, spr_kodama_of_the_west, spr_aetherdrift, spr_yamazaki, spr_awakening_zone, spr_mabel, spr_soul_of_innistrad, spr_summary_judgement, spr_entropic, spr_enduring_renewal, spr_llyrgoyf, spr_phyrexian, spr_phyrexia_2, spr_born_of]
forced_card_two[i] = [spr_abbeymatron, spr_ebon_fallen, spr_convincing_mirage, spr_alaborn_cavalier, spr_brainwash, spr_Counterspell308, spr_alabaster_leech]
requirements[i] = ["Sets"]

i++
all_conditions_title[i] = "The Good Old Days v2"
all_conditions_images[i] = spr_dualdeck
all_conditions_text[i] = "You can only play cards from the same set. Your set must be one of the first two cards and you are not locked to any colors. You also don't have to use each card below"
forced_card_one[i] = [spr_dd2, spr_dd8, spr_dd9, spr_dd10, spr_elvesvgoblin, spr_dd11, spr_dd12]
forced_card_two[i] = [spr_dd1, spr_dd3, spr_dd5, spr_dd6, spr_dd7, spr_dd4, spr_dd14, spr_dd13]
requirements[i] = ["Sets", "Expert"]

i++
all_conditions_title[i] = "Its Christmas Already"
all_conditions_images[i] = spr_snowday
all_conditions_text[i] = "All of your cards (including lands) must have the 'snow' type or mention 'ice', 'snow', or something holiday related"
forced_card_one[i] = [spr_abominable_snow, spr_mayabel, spr_snow_king, spr_snow_necromancer, spr_svella, spr_snow_board_wipe, spr_thermal_flux, spr_snow_necromancer, spr_decorated_knight]
forced_card_two[i] = [spr_gingerbrute, spr_goblin_snowman, spr_snow_blue_red, spr_snow_green_white, spr_snow_land_blue_black, spr_tough_cookie, spr_raindeer, spr_generous_gift, spr_rimestag]
requirements[i] = ["Deck Building", "Card Elements", "Card Art"]

i++
all_conditions_title[i] = "As a Child, I Yearned for the Mines"
all_conditions_images[i] = spr_spelunky
all_conditions_text[i] = "All of your lands must have the cave or lair type or have cave in the name. You aren't locked to any color when choosing your cards."
forced_card_one[i] = [spr_sunken_citadel, spr_hidden_cave, spr_forest, spr_underground_mort, spr_underground_sea, spr_dark_depth]
forced_card_two[i] = [spr_delve, spr_spelunking, spr_bat_colony, spr_tunnel, spr_bat, spr_jadelight, spr_cave_worm, spr_cave_in, spr_cave_in_2, spr_confluence, spr_leech, spr_everflowing, spr_stalagtite]
requirements[i] = ["Deck Building", "Card Elements"]

i++
all_conditions_title[i] = "Universes Peakyond"
all_conditions_images[i] = spr_tobey
all_conditions_text[i] = "All of your cards must be from universes beyond (excluding basic lands). You can not have two cards from the same property (excluding duplicates)"
forced_card_one[i] = [spr_kraven, spr_karlach_fury_of_avernus, spr_hope, spr_cloud, spr_spiderman2099, spr_beholder, spr_ultima, spr_clive, spr_amass, spr_gandalf, spr_gandalfs_sanction, spr_lash_of_balrog, spr_MadameWebClairvoyant, spr_Morbius]
forced_card_two[i] = [spr_makari, spr_chun_li, spr_miku, spr_optimus, spr_sonic_the_hedgehog, spr_neegen, spr_smothering, spr_wolverine, spr_sister_of_silence]
requirements[i] = ["Sets", "Deck Building", "Easy"]

i++
all_conditions_title[i] = "Keyword Centric"
all_conditions_images[i] = spr_peak
all_conditions_text[i] = "You must have at least 30 cards in your deck with keywords (Lifelink, Reach, Flying, etc) seen in the first two cards. You aren't locked to any color when makings your deck."
forced_card_one[i] = [spr_wall, spr_graft, spr_ravenous, spr_jumpstart, spr_horsemanship, spr_for_mirrodin, spr_exploit_2, spr_entwine, spr_prototype, spr_flesh_and_blood, spr_cyclops, spr_w2]
forced_card_two[i] = [spr_level_up, spr_transmute, spr_ripple, spr_sensei_golden_tail, spr_cleave, spr_fabricate, spr_surge_of_zeal, spr_unholy_gradle, spr_ayesha_tanaka, spr_sunburst, spr_embalm, spr_strive]
requirements[i] = ["Expert", "Card Elements"]

i++
all_conditions_title[i] = "Artifacts"
all_conditions_images[i] = spr_artifact
all_conditions_text[i] = "You can only play artifact cards (your deck can only include max of 10 basic lands and they must be wastes)"
forced_card_one[i] = [spr_spaceship_1, spr_spaceship_10, spr_spaceship_11, spr_spaceship14, spr_spaceship_13, spr_spaceship_16, spr_spaceship_2, spr_spaceship_4, spr_spaceship_5, spr_spaceship_6, spr_spaceship_7, spr_spaceship_8, spr_spaceship_9]
forced_card_two[i] = [spr_landtree, spr_artland1, spr_artland2, spr_artland3, spr_artland4, spr_artland6, spr_artland7]
requirements[i] = ["Deck Building", "Easy"]

i++
all_conditions_title[i] = "Mana Pips"
all_conditions_images[i] = spr_mana_pips
all_conditions_text[i] = "All of your non-land cards must have the same number of colored mana pips on the card (must be greater than 1 of any color)"
forced_card_one[i] = [spr_ardenvale, spr_thistledown_liege, spr_cait, spr_manapips_2, spr_linden, spr_angarath, spr_spaceship_manacolor2, spr_abbadon, spr_siege_rhino, spr_mana_pips, spr_nahiri, spr_kirrick, spr_norn, spr_cosmogoyf, spr_magnivore, spr_edgar, spr_mina_and_denn]
forced_card_two[i] = [spr_landtree, spr_artland1, spr_artland2, spr_artland3, spr_artland4, spr_artland6, spr_artland7, spr_breeding_pool_land, spr_numbus_maze_land, spr_spirebluff_canal_land, spr_raugrin_land, spr_rejuvinating_springs, spr_minas_tirith, spr_minesofmoria, spr_hall_of_the_bandit_lord_land, spr_lindblum_industrial, spr_gold_saucer, spr_raging_ravine]
requirements[i] = ["Card Elements", "Easy"]

i++
all_conditions_title[i] = "Devotion"
all_conditions_images[i] = spr_eddie
all_conditions_text[i] = "All of your non-land cards must have the exact same devotion (and the devotion must be greater than 1 of any color). You only need to use two of the given cards."
forced_card_one[i] = [spr_cosmogoyf, spr_magnivore, spr_m5, spr_transmute, spr_fade_counters, spr_flood_counter, spr_boros_recruit, spr_heliod, spr_spaceship_13, spr_siege_rhino, spr_dm1, spr_dm2, spr_dm3, spr_dm5, spr_dm6, spr_dm7]
forced_card_two[i] = [spr_devotion, spr_devotion2, spr_devotion3, spr_devotion4, spr_devotion5, spr_devotion6, spr_devotion7, spr_devotion8]
requirements[i] = ["Card Elements", "Expert"]

i++
all_conditions_title[i] = "Creative Naming"
all_conditions_images[i] = spr_naming
all_conditions_text[i] = "Select one of your first two cards. All of the cards, excluding lands, must share a word with that card in its name. You aren't locked to any color when making your deck"
forced_card_one[i] = [spr_celes, spr_w1, spr_dwarf, spr_aetherdrift, spr_all_that_glitters, spr_zombie, spr_black_dragon, spr_great_power, spr_biolante, spr_mechagodzilla, spr_tree, spr_blessed_wine]
forced_card_two[i] = [spr_lantern3, spr_elvish, spr_spaceship_1, spr_shimmer_myr, spr_beholder, spr_nettle_drone, spr_renegade, spr_infinite_obliteration, spr_alchemists, spr_sensei_golden_tail, spr_paradox_engine, spr_giant_shark, spr_savage, spr_thallid]
requirements[i] = ["Card Elements", "Expert"]

i++
all_conditions_title[i] = "Sophisticated Deck"
all_conditions_images[i] = spr_moustache
all_conditions_text[i] = "All of the card art in your deck (excluding lands) must contain a man with a luscious moustache"
forced_card_one[i] = [spr_dwarf, spr_m2, spr_m5, spr_m6, spr_m8, spr_socrates, spr_eggman]
forced_card_two[i] = [spr_m1, spr_m3, spr_m4, spr_m7, spr_gandalf, spr_transmute, spr_one_wth]
requirements[i] = ["Card Art", "Easy"]

i++
all_conditions_title[i] = "Spell Counters"
all_conditions_images[i] = spr_spell_counter
all_conditions_text[i] = "At least 12 cards in your deck must reference the counters listed in the cards below"
forced_card_one[i] = [spr_age_counters, spr_energy_counters, spr_shield_counters, spr_fade_counters, spr_oil_counters, spr_rad_counters, spr_thallid_2]
forced_card_two[i] = [spr_brick_counters, spr_l1, spr_l2, spr_l3, spr_l4, spr_l5, spr_l6, spr_divinity_counters, spr_flood_counter, spr_feral_ghoul]
requirements[i] = ["Card Elements"]

i++
all_conditions_title[i] = "Transforming"
all_conditions_images[i] = spr_transform
all_conditions_text[i] = "At least 40 of your non-basic land cards must transform"
forced_card_one[i] = [spr_t1, spr_t2, spr_t3, spr_t4, spr_t5, spr_t6, spr_t7, spr_t8, spr_t9, spr_t10, spr_t11, spr_t12, spr_t13, spr_t14, spr_t15, spr_t16, spr_t17, spr_t18]
forced_card_two[i] = [spr_te1, spr_te2, spr_te3, spr_gateway, spr_ship596, spr_dagger]
requirements[i] = ["Card Elements"]

i++
all_conditions_title[i] = "Scholar"
all_conditions_images[i] = spr_scientist
all_conditions_text[i] = "All of your cards (excluding basic lands) must have the same number of lines of card text (use one of the three cards below). This does not count flavor text."
forced_card_one[i] = [spr_t1, spr_t2, spr_raindeer, spr_tough_cookie, spr_ExecutionersSwing, spr_mortify, spr_inkshield, spr_gogo, spr_godzilla, spr_cosmogoyf]
forced_card_two[i] = [spr_horn_of_gondor, spr_enduring_renewal, spr_sister_of_silence, spr_flayed_ones, spr_devoid, spr_dd5, spr_dd3, spr_cantivore]
requirements[i] = ["Card Elements"]

max_prompts = i + 1
num_seen = max_prompts

current_pot = []
seen_pot = []

var ref_arr = []
for (var m = 0; m < array_length(all_requirements); m++) {
	ref_arr[m] = all_requirements[m][1]
}

for (var j = 0; j < max_prompts; j++) {
	var temp_arr = []
	for (var o = 0; o < array_length(requirements[j]); o++) {
		var ind = 0
		ind = array_get_index(ref_arr, requirements[j][o])
		array_push(temp_arr, ind)
	}
	requirements[j] = temp_arr
	array_push(current_pot, j)	
}