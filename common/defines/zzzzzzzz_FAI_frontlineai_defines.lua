-- =====================================================================================
 -- FRONTLINE AI — NDefines Override File
 -- =====================================================================================
 -- Annotation legend:
 --   [FAI]      : FrontlineAI original define (core mod value)
 --   [VNR]      : Value from VNR Navy AI overhaul (navy section)
 --   [BIC]      : Ported from Black Ice mod
 --   [SUPERCHARGER] : Verified to measurably improve AI decision quality
 --   [RISKY]    : Potentially destabilizing — monitor carefully
 -- =====================================================================================

 -- =====================================================================================
 -- AGGRESSIVENESS
 -- =====================================================================================
NDefines.NAI.AGGRESSIVENESS_CHECK_BASE = 1.3  -- vanilla 1.5 | front comparison where ai will consider aggressive stance, unless it is already then the number above is used | [v12] go aggressive on a front at 1.3x local strength (was 1.5)
NDefines.NAI.AGGRESSIVENESS_CHECK_EASY_TARGET = -0.5  -- vanilla -0.3 | if target nation is flagged as easy target we also adjust down the front comparison needed | [FAI]
NDefines.NAI.AGGRESSIVENESS_CHECK_CAREFUL = 0.7  -- vanilla 0.6 | at what front strength balance do we go careful | [v12] careful below 0.8x local strength (was 0.7)
NDefines.NAI.AGGRESSIVENESS_CHECK_PARTLY_FORTIFIED = 2.0  -- vanilla 2.0 | if front strength balance is at or above this value versus a party fortified enemy, we do a balanced attack | [v3] was 6.0 | [v12] back to vanilla (was 3.0)
NDefines.NAI.AGGRESSIVENESS_CHECK_FULLY_FORTIFIED = 10  -- vanilla 10 | if front strength balance is at or above this value versus a fully fortified enemy with no weak points, we do a balanced attack instead being careful | [v12] back to vanilla (was 13.0)
NDefines.NAI.AGGRESSIVENESS_CHECK_FULLY_FORTIFIED_POCKET = 4  -- vanilla 6 | if front strength balance is at or above this value versus a fully fortified enemy in a pocket, we do a balanced attack instead being careful | [v12] crush fortified pockets from 4x (was 7.0)
NDefines.NAI.AGGRESSIVENESS_CHECK_PARTLY_FORTIFIED_WEAK_POINTS = 0.9  -- vanilla 0.75 | if front strength balance is at or above this value versus a party fortified enemy, we rush attack weak points; below this value, we are careful | [v12] rush the weak points of a partly fortified line from 0.9x (was 1.5: almost never)
NDefines.NAI.AGGRESSIVENESS_BONUS_FOR_FRONTS_THAT_ARE_ON_HIGH_AGGRESSIVENESS = -0.3  -- vanilla -0.4 | AI gets a bonus to aggresiveness if it is already executing an aggressive plan (lower is more aggressive) | [FAI] | [v3] was -0.55: less snowballing into rush mode | [v12] a front already attacking keeps going down to 1.0x (was -0.45)

 -- =====================================================================================
 -- RESEARCH
 -- =====================================================================================
NDefines.NAI.RESEARCH_DAYS_BETWEEN_WEIGHT_UPDATE = 1  -- vanilla 7 | Refreshes need scores based on country situation.
NDefines.NAI.MAX_AHEAD_RESEARCH_PENALTY = 7  -- vanilla 3 | Max ahead of time penalty AI will ever consider (this also includes BASE_YEAR_AHEAD_PENALTY_FACTOR, so not the raw time)
NDefines.NAI.XP_RATIO_REQUIRED_TO_RESEARCH_WITH_XP = 3.0  -- vanilla 2.0 | AI will at least need this amount of xp compared to cost of a tech to reserch it with XP
NDefines.NAI.RESEARCH_WITH_XP_AI_WEIGHT_MULT = 1.5  -- vanilla 1.2 | AI will bump score of a research with this mult if it can use XP
-- [v12] not in the 1.20 00_defines.lua, did nothing: NDefines.NAI.RESEARCH_NEW_WEIGHT_FACTOR = 0.5                -- vanilla 0.5 | impact of unexplored tech weights; higher = more random exploration
NDefines.NAI.RESEARCH_AHEAD_OF_TIME_FACTOR = 5.0  -- vanilla 4.0 | To which extent AI should care about ahead of time penalties to research
NDefines.NAI.RESEARCH_BASE_DAYS = 60  -- vanilla 60 | AI adds a base number of days when weighting completion time for techs to ensure it doesn't only research quick techs
NDefines.NAI.RESEARCH_YEARS_BEHIND_FACTOR = 0.3  -- vanilla 0.2 | To which extent AI should care about not falling behind (i.e. increase weight for old tech) | [FAI]
NDefines.NAI.RESEARCH_LAND_DOCTRINE_NEED_GAIN_FACTOR = 0.12  -- vanilla 0.15 | Multiplies value based on relative military industry size / country size.
NDefines.NAI.RESEARCH_NAVAL_DOCTRINE_NEED_GAIN_FACTOR = 0.075  -- vanilla 0.05 | Multiplies value based on relative naval industry size / country size.
NDefines.NAI.RESEARCH_AHEAD_BONUS_FACTOR = 10.0  -- vanilla 4.0 | To which extent AI should care about ahead of time bonuses to research
NDefines.NAI.RESEARCH_BONUS_FACTOR = 2.0  -- vanilla 5.0 | To which extent AI should care about research speed bonuses

 -- =====================================================================================
 -- LAND AI — FRONT MANAGEMENT & UNIT ASSIGNMENT
 -- =====================================================================================
NDefines.NAI.EASY_TARGET_FRONT_IMPORTANCE = 5.0  -- vanilla 7.5 | How much extra focus the AI should put on who it considers to be the easiest target.
NDefines.NAI.MAIN_ENEMY_FRONT_IMPORTANCE = 4.0  -- vanilla 4.0 | How much extra focus the AI should put on who it considers to be its current main enemy.

NDefines.NAI.ASSIGN_TANKS_TO_WAR_FRONT = 5.0  -- vanilla 6.0 | Scoring factor for assigning divisions with 'role = armor' or 'front_role_override = offence' to active war fronts | [FAI] [SUPERCHARGER] | [v13] was 60.0: score is capped at 5, so 5 keeps every front ranked; 60 hit the cap almost everywhere
NDefines.NAI.ASSIGN_TANKS_TO_NON_WAR_FRONT = 0.1  -- vanilla 0.4 | Scoring factor for assigning divisions with 'role = armor' or 'front_role_override = offence' to non-war fronts | [FAI]
NDefines.NAI.ASSIGN_TANKS_TO_MOUNTAINS = -20  -- vanilla -6.0 | factor for assigning tank divisions to fronts with mountains (proportional to how much of that terrain type)
NDefines.NAI.ASSIGN_TANKS_TO_JUNGLE = -20  -- vanilla -6.0 | factor for assigning tank divisions to fronts with jungle (proportional to how much of that terrain type)
NDefines.NAI.ASSIGN_MOUNTAINEERS_TO_MOUNTAINS = 50.0  -- vanilla 10.0 | factor for assigning mountaineer divisions to fronts with mountains (proportional to how much of that terrain type)

NDefines.NAI.UPDATE_SUPPLY_MOTORIZATION_FREQUENCY_HOURS = 20  -- vanilla 52; | Check if activating motorization would improve supply situation this often. | [FAI]

NDefines.NAI.CANCEL_COMBAT_DISADVANTAGE_RATIO = 1.3  -- vanilla 1.5 | If the enemy's advantage ratio over us during (normal) combat is more than <value>, allow canceling the attack | [FAI]
NDefines.NAI.CANCEL_COMBAT_MIN_DURATION_HOURS = 24  -- vanilla 48 | Only allow cancelling (normal) combat if at least <value> hours have passed | [FAI v2] restored to vanilla: allowed to bail from hopeless fights a day earlier
NDefines.NAI.CANCEL_INVASION_COMBAT_DISADVANTAGE_RATIO = 3.0  -- vanilla 3.5 | If the enemy's advantage ratio over us during invasion combat is more than <value>, allow canceling the attack | [FAI]
NDefines.NAI.CANCEL_INVASION_COMBAT_MIN_DURATION_HOURS = 168  -- vanilla 720 | Only allow cancelling invasion combat if at least <value> hours have passed | [FAI]

NDefines.NAI.REDEPLOY_DISTANCE_VS_ORDER_SIZE = 0.6  -- vanilla 1.0 | Factor applied to the path length of a unit compared to length of an order to determine if it should use strategic redeployment
NDefines.NAI.UNIT_ASSIGNMENT_TERRAIN_IMPORTANCE = 20.0  -- vanilla 10.0 | Terrain score for units are multiplied by this when the AI is deciding which front they should be assigned to

NDefines.NAI.FORTIFIED_RATIO_TO_CONSIDER_A_FRONT_FORTIFIED = 0.45  -- vanilla 0.5 | ai will consider a front fortified if this ratio of provinces has fort
NDefines.NAI.HEAVILY_FORTIFIED_RATIO_TO_CONSIDER_A_FRONT_FORTIFIED = 0.6  -- vanilla 0.5 | ai will consider a front super fortified if this ratio of provinces has lots of forts
NDefines.NAI.FORTIFIED_MIN_ORG_FACTOR_TO_CONSIDER_A_FRONT_FORTIFIED = 0.55  -- vanilla 0.2 | ai will treat fortified provinces as unfortified if no unit in that province has an organization factor at least this high | [FAI]

NDefines.NAI.DYNAMIC_STRATEGIES_THREAT_FACTOR = 8.0  -- vanilla 4.0 | How much threat generated by other countries effects generated strategies
NDefines.NAI.BASE_DISTANCE_TO_CARE = 400.0  -- vanilla 600.0 | Countries that are too far away are less interesting in diplomacy

NDefines.NAI.FRONT_EVAL_UNIT_ACCURACY = 1.0  -- vanilla 1.0 | scale how stupid ai will act on fronts. 0 is potato | [FAI] [SUPERCHARGER]
NDefines.NAI.FRONT_EVAL_PERCENT_TO_ASSIST_ALLY_FRONT = 0.5  -- vanilla 0.5 | percentage of how many units the AI thinks it should have compared to an ally before considering sending units | [FAI v2] UNCHANGED, documented as A/B test lever for the ally-front bug: comment direction is ambiguous and no reliable community documentation exists -- do not tune blind
NDefines.NAI.PLAN_STEP_COST_LIMIT = 15  -- vanilla 9 | When stepping to draw a plan this cost makes it break if it hits hard terrain (multiplied by number of desired steps) | [FAI] [SUPERCHARGER] | [v3] was 200: plans stop drawing arrows straight through mountains and rivers
NDefines.NAI.PLAN_STEP_COST_LIMIT_REDUCTION = 2  -- vanilla 3 | Cost limit is reduced per iteration, making hard terrain less likely to be crossed the further into enemy territory it is | [FAI]
NDefines.NAI.PLAN_ATTACK_DEPTH_FACTOR = 0.5  -- vanilla 0.5 | Factor applied to size or enemy being attacked. | [FAI]
NDefines.NAI.MIN_AI_UNITS_PER_TILE_FOR_STANDARD_COHESION = 1.5  -- vanilla 1.5 | How many units should we have for each tile along a front in order to switch to standard cohesion (less moving around)

NDefines.NAI.FRONT_CUTOFF_MIN_EDGE_PROXIMITY = 1  -- vanilla 2 | Minimum number of provinces to the front edge to determine for cutoff oportunity.
NDefines.NAI.FRONT_BULGE_RATIO_LOWER_CUTOFF = 0.85  -- vanilla 0.95 | If local bulginess drops below this, a point of interest is found | [FAI]
NDefines.NAI.FRONT_BULGE_RATIO_UPPER_CUTOFF = 1.25  -- vanilla 1.5 | If total bulginess is lower than this, the front is ignored. | [FAI]

NDefines.NAI.ASSIGN_FRONT_ARMY_SOFT_ATTACK_FACTOR = 0.1  -- vanilla 0.1 | Importance of unit's ARMY_SOFT_ATTACK stat when assigning to a front
NDefines.NAI.ASSIGN_FRONT_ARMY_HARD_ATTACK_FACTOR = 0.1  -- vanilla 0.1 | Importance of unit's ARMY_HARD_ATTACK stat when assigning to a front
NDefines.NAI.ASSIGN_FRONT_ARMY_BREAKTHROUGH_FACTOR = 0.1  -- vanilla 0.2 | Importance of unit's ARMY_BREAKTHROUGH stat when assigning to a front
NDefines.NAI.ASSIGN_DEFENSE_ARMY_DEFENSE_FACTOR = 3.0  -- vanilla 3.0 | Importance of unit's ARMY_DEFENSE stat when assigning to an area defense order
NDefines.NAI.ASSIGN_DEFENSE_ARMY_ENTRENCHMENT_FACTOR = 2.0  -- vanilla 2.0 | Importance of unit's ARMY_ENTRENCHMENT stat when assigning to an area defense order
NDefines.NAI.ASSIGN_DEFENSE_TEMPLATE_CLASS_SCORE = 3.0  -- vanilla 3.0 | Importance of unit's AI template class (AREA_DEFENSE, CAVALRY) when assigning to an area defense order
NDefines.NAI.ASSIGN_INVASION_AMPHIBIOUS_ATTACK_FACTOR = 50.0  -- vanilla 50.0 | Importance of unit's amphibious attack adjuster when assigning to an invasion order
NDefines.NAI.ORDER_ASSIGNMENT_DISTANCE_FACTOR = 5.0  -- vanilla 2.0 | When the AI assigns units to orders, how much should distance be taken into account?
NDefines.NAI.UNIT_ASSIGNMENT_STATS_IMPORTANCE = 2.0  -- vanilla 3.0 | Stats score for units are multiplied by this when the AI is deciding which front they should be assigned to

NDefines.NAI.ASSIGN_FRONT_TERRAIN_ATTACK_FACTOR = 3.0  -- vanilla 3.0 | Importance of unit's terrain adjusted attack stat when assigning to a front
NDefines.NAI.ASSIGN_FRONT_TERRAIN_DEFENSE_FACTOR = 1.0  -- vanilla 1.0 | Importance of unit's terrain adjusted defense stat when assigning to a front
NDefines.NAI.ASSIGN_FRONT_TERRAIN_MOVEMENT_FACTOR = 2.0  -- vanilla 2.0 | Importance of unit's terrain adjusted movement stat when assigning to a front
NDefines.NAI.ASSIGN_DEFENSE_TERRAIN_ATTACK_FACTOR = 0.5  -- vanilla 0.5 | Importance of unit's terrain adjusted attack stat when assigning to an area defense order
NDefines.NAI.ASSIGN_DEFENSE_TERRAIN_DEFENSE_FACTOR = 4.0  -- vanilla 4.0 | Importance of unit's terrain adjusted defense stat when assigning to an area defense order
NDefines.NAI.ASSIGN_DEFENSE_TERRAIN_MOVEMENT_FACTOR = 0.5  -- vanilla 0.5 | Importance of unit's terrain adjusted movement stat when assigning to an area defense order

NDefines.NAI.ENEMY_FORTIFICATION_FACTOR_FOR_FRONT_REQUESTS = 1.0  -- vanilla 2.0 | front unit request factor at max enemy fortification
NDefines.NAI.AI_FRONT_MOVEMENT_FACTOR_FOR_READY = 0.25  -- vanilla 0.25 | If less than this fraction of units on a front is moving, AI sees it as ready for action

NDefines.NAI.DIVISION_SUPPLY_RATIO_TO_MOTORIZE = 0.90  -- vanilla 0.80 | If supply ratio is less than this, consider motorizing any applicable nearby supply hub
NDefines.NAI.ENTRENCHMENT_WEIGHT = 5.0  -- vanilla 2.0 | AI should favour units with less entrenchment when assigning units around.
NDefines.NAI.MAX_MICRO_ATTACKS_PER_ORDER = 5  -- vanilla 3 | AI goes through its orders and checks if there are situations to take advantage of | [v13] was 10: fewer scattered one-division attacks
NDefines.NAI.MICRO_POCKET_SIZE = 8  -- vanilla 4 | Pockets with a size equal to or lower than this will be mocroed by the AI, for efficiency.
NDefines.NAI.POCKET_DISTANCE_MAX = 20000  -- vanilla 40000 | shortest square distance we bother about chasing pockets | [v3] was 6000: chases pockets further away

NDefines.NAI.MIN_PLAN_VALUE_TO_MICRO_INACTIVE = 0.15  -- vanilla 0.25 | The AI will not consider members of groups which plan is not activated AND evaluates lower than this. | [v3] was 0.0
NDefines.NAI.FRONT_UNITS_CAP_FACTOR = 13.0  -- vanilla 15.0 | A factor applied to total front size and supply use. Primarily effects small fronts
NDefines.NAI.RAIDS_CREATE_FREQUENCY_DAYS = 20  -- vanilla 7 | How often will AI run its raid creation logic. Lowering this number may decrease performance.
NDefines.NAI.RAIDS_COMMAND_POWER_CAP_TO_CREATE = 150.0  -- vanilla 60.0 | The AI will only try to create new raids if the command power cap is at least this.
NDefines.NAI.COMMAND_POWER_BEFORE_SPEND_ON_TRAITS = 10.0  -- vanilla 30.0

-- [v12] not in the 1.20 00_defines.lua, did nothing: NDefines.NAI.PLAN_FRONT_SECTION_MAX_LENGTH = 8                    -- vanilla 10
-- [v12] not in the 1.20 00_defines.lua, did nothing: NDefines.NAI.PLAN_FRONT_SECTION_MIN_LENGTH = 3                     -- vanilla 5

NDefines.NAI.MANPOWER_RATIO_CAREFULNESS_THRESHOLD = 0.08  -- vanilla 0.05 | if manpower ratio (available/used-by-army) is less than this, start being more careful with plan execution (i.e. don't throw your men into the meat grinder if you're running out of manpower) | [FAI] | [v12] was 0.15
NDefines.NAI.DEFAULT_SUPPLY_TRUCK_BUFFER_RATIO = 2.0  -- vanilla 1.5 | ai will set to truck buffer ratio to this. can be modified by wanted_supply_trucks min_wanted_supply_trucks ai strats | [FAI]

 -- =====================================================================================
 -- FRONT COHESION & WAR READINESS
 -- =====================================================================================
NDefines.NAI.DECLARE_WAR_MIN_FRONT_SIZE_TO_CONSIDER_FOR_NOT_READY = 0.08  -- vanilla 0.04 | fronts with less armies than this ratio compared to total number of armies are ignored when ai checks if it is ready for war | [FAI]
NDefines.NAI.MIN_FRONT_SIZE_TO_CONSIDER_STANDARD_COHESION = 12  -- vanilla 12 | How long should fronts be before we consider switching to standard cohesion (under this, standard cohesion fronts will switch back to relaxed) | [FAI]
NDefines.NAI.MIN_SUPPLY_USE_SANITY_CAP = 150  -- vanilla 100 | Ignore supply cap if below this value when deciding on how many divisions to produce. | [FAI]

 -- =====================================================================================
 -- UNIT ORG / STR CLASSIFICATION THRESHOLDS
 -- =====================================================================================
 -- Org thresholds: vanilla WEAK 0.25 / NORMAL 0.35 / STRONG 0.75
NDefines.NAI.ORG_UNIT_WEAK = 0.3  -- vanilla 0.25 | Organization % for unit to be considered weak | [FAI]
NDefines.NAI.ORG_UNIT_NORMAL = 0.40  -- vanilla 0.35 | Organization % for unit to be considered normal | [FAI]
NDefines.NAI.ORG_UNIT_STRONG = 0.75  -- vanilla 0.75 | Organization % for unit to be considered strong

 -- Str thresholds: vanilla WEAK 0.30 / NORMAL 0.40 / STRONG 0.70
NDefines.NAI.STR_UNIT_WEAK = 0.4  -- vanilla 0.30 | Strength (equipment) % for unit to be considered weak | [FAI]
NDefines.NAI.STR_UNIT_NORMAL = 0.50  -- vanilla 0.4 | Strength (equipment) % for unit to be considered normal | [FAI]
NDefines.NAI.STR_UNIT_STRONG = 0.75  -- vanilla 0.70 | Strength (equipment) % for unit to be considered strong | [FAI]

 -- Plan attack minimum org thresholds by aggression mode (HIGH=aggressive, MED=balanced, LOW=careful)
 -- Note: these affect both AI and player battleplanner
NDefines.NAI.PLAN_ATTACK_MIN_ORG_FACTOR_HIGH = 0.50  -- vanilla 0.45 | [FAI v2] anti-suicide floor: delays attacks until org recovers, never creates passivity | [v3] anti-suicide floor raised toward vanilla 0.45: attacks wait for org
NDefines.NAI.PLAN_ATTACK_MIN_ORG_FACTOR_MED = 0.65  -- vanilla 0.7 | (LOW,MED,HIGH) corresponds to the plan execution agressiveness level. | [FAI v2] | [v3] raised toward vanilla 0.7
NDefines.NAI.PLAN_ATTACK_MIN_ORG_FACTOR_LOW = 0.80  -- vanilla 0.85 | Minimum org % for a unit to actively attack an enemy unit when executing a plan | [v3] raised toward vanilla 0.85

NDefines.NAI.PLAN_ATTACK_MIN_STRENGTH_FACTOR_HIGH = 0.35  -- vanilla 0.30 | [v12] aggressive: down to 35% (was 0.5)
NDefines.NAI.PLAN_ATTACK_MIN_STRENGTH_FACTOR_MED = 0.5  -- vanilla 0.50 | [v12] balanced: down to 50% (was 0.6)
NDefines.NAI.PLAN_ATTACK_MIN_STRENGTH_FACTOR_LOW = 0.65  -- vanilla 0.60 | Minimum strength for a unit to actively attack an enemy unit when executing a plan | [v12] careful: divisions attack down to 65% strength (was 0.75)

NDefines.NAI.GARRISON_FRACTION = 0.1  -- vanilla 0.0 | How large part of a front should always be holding the line rather than advancing at the enemy | [FAI] [RISKY] -- raised 0.0->0.1: keeps a holding reserve so the more aggressive cascade doesn't dissolve its own line and get counter-encircled
NDefines.NAI.LOCATION_BALANCE_TO_ADVANCE = 0.1  -- vanilla 0.0 | Limit on location strength balance between country and enemy for unit to dare to move forward.

 -- =====================================================================================
 -- CAREFUL AI MODE OVERRIDES
 -- =====================================================================================
-- [v3] removed: NDefines.NAI.PLAN_EXECUTE_CAREFUL_LIMIT = 5  -- vanilla 25 | When looking for an attack target, this score limit is required in the battle plan to consider province for attack | [FAI]  -- wrong namespace (vanilla key is NMilitary) so it never applied; moving it would make careful mode far more aggressive, so vanilla 25 stays
-- [v7] back to vanilla 5 (careful mode refused every fort level 3+ province once v3 made this line load): NDefines.NMilitary.PLAN_EXECUTE_CAREFUL_MAX_FORT = 3  -- vanilla 5 | If execution mode is set to careful, units will not attack provinces with fort levels greater than or equal to this | [FAI] | [v3] namespace fixed (was NAI, never applied)

 -- =====================================================================================
 -- BATTLEPLANNER — ATTACK SCORING & PROVINCE IMPORTANCE
 -- =====================================================================================
NDefines.NMilitary.PLAN_BLITZ_OPTIMISM = 0.3  -- vanilla 0.2 | Additional combat balance value in favor of blitzing side when considering targets (not a combat bonus, just offsets planning) | [FAI v2] 0.4->0.3: inflated odds were the bait/stacked-province suicide contributor
NDefines.NMilitary.MIN_BALANCE_SCORE_TO_PROCEED_ATTACK = 0.25  -- vanilla 0.2 | --A combat balance score of less than this will prevent auto attacking | [FAI]

NDefines.NMilitary.PLAN_SPREAD_ATTACK_WEIGHT = 3.0  -- vanilla 12.0 | The higher the value, the less it should crowd provinces with multiple attacks. | [FAI] | [v3] was 300: lets the AI stack attacks on one province to break through | [v13] was 12.0: stack attacks on one province; never below 1; also affects player battle plans
NDefines.NMilitary.PLAN_MIN_AUTOMATED_EMPTY_POCKET_SIZE = 5  -- vanilla 2 | The battle plan system will only automatically attack provinces in pockets that has no resistance and are no bigger than these many provinces | [FAI]
NDefines.NMilitary.FRONTLINE_EXPANSION_FACTOR = 0.4  -- vanilla 0.6 | When attacking along a frontline, how much should units spread out as they advance. 0.0 means head (more or less) directly to the drawn frontline, with no distractions | [FAI] | [v3] was 0.0: units spread along the advance so flanks close pockets
NDefines.NMilitary.FRONT_MIN_PATH_TO_REDEPLOY = 4  -- vanilla 8 | If a units path is at least this long to reach its front location, it will strategically redeploy. | [FAI]

NDefines.NAI.PLAN_MIN_SIZE_FOR_FALLBACK = 50  -- vanilla 50 | A country with less provinces than this will not draw fallback plans, but rather station their troops along the front | [FAI]
NDefines.NAI.FALLBACK_LOSING_FACTOR = 1.0  -- vanilla 1.0 | The lower this number, the longer the AI will hold the line before sending them to the fallback line | [v3] was 1.0: hold the line longer before falling back

 -- Front province importance — VP tiers
--NDefines.NMilitary.PLAN_PROVINCE_LOW_VP_IMPORTANCE_AREA = 4.0      -- vanilla 4.0 | [v3] commented out: no such key in the game defines (vanilla spells these PLAN_PORVINCE_, set below)
--NDefines.NMilitary.PLAN_PROVINCE_MEDIUM_VP_IMPORTANCE_AREA = 6.0   -- vanilla 6.0 | [v3] commented out: no such key in the game defines (vanilla spells these PLAN_PORVINCE_, set below)
--NDefines.NMilitary.PLAN_PROVINCE_HIGH_VP_IMPORTANCE_AREA = 20.0    -- vanilla 20.0 | [v3] commented out: no such key in the game defines (vanilla spells these PLAN_PORVINCE_, set below)

 -- Front province importance — infrastructure
--NDefines.NMilitary.PLAN_PROVINCE_PORT_BASE_IMPORTANCE = 15.0       -- vanilla 9.0 | [FAI] raised port importance significantly | [v3] commented out: no such key in the game defines (vanilla spells these PLAN_PORVINCE_, set below)
--NDefines.NMilitary.PLAN_PROVINCE_PORT_LEVEL_FACTOR = 0.5           -- vanilla 0.5 | [v3] commented out: no such key in the game defines (vanilla spells these PLAN_PORVINCE_, set below)
--NDefines.NMilitary.PLAN_PROVINCE_AIRFIELD_BASE_IMPORTANCE = 3.0    -- vanilla 3.0 | [v3] commented out: no such key in the game defines (vanilla spells these PLAN_PORVINCE_, set below)
--NDefines.NMilitary.PLAN_PROVINCE_AIRFIELD_POPULATED_FACTOR = 1.5   -- vanilla 1.5 | [v3] commented out: no such key in the game defines (vanilla spells these PLAN_PORVINCE_, set below)
--NDefines.NMilitary.PLAN_PROVINCE_AIRFIELD_LEVEL_FACTOR = 0.25      -- vanilla 0.25 | [v3] commented out: no such key in the game defines (vanilla spells these PLAN_PORVINCE_, set below)
--NDefines.NMilitary.PLAN_PROVINCE_RESISTANCE_BASE_IMPORTANCE = 10.0 -- vanilla 10.0 | [v3] commented out: no such key in the game defines (vanilla spells these PLAN_PORVINCE_, set below)

 -- =====================================================================================
 -- BATTLEPLANNER — AREA DEFENSE PROVINCE SCORING
 -- =====================================================================================
NDefines.NMilitary.PLAN_PROVINCE_BASE_IMPORTANCE = 4.0  -- vanilla 2.0 | Used when calculating the calue of front and defense area provinces for the battle plan system
NDefines.NMilitary.PLAN_PROVINCE_LOW_VP_IMPORTANCE_FRONT = 4.0  -- vanilla 2.0 | Used when calculating the calue of fronts in the battle plan system
NDefines.NMilitary.PLAN_PROVINCE_MEDIUM_VP_IMPORTANCE_FRONT = 4.5  -- vanilla 2.25 | Used when calculating the calue of fronts in the battle plan system
NDefines.NMilitary.PLAN_PROVINCE_HIGH_VP_IMPORTANCE_FRONT = 5.0  -- vanilla 2.75 | Used when calculating the calue of fronts in the battle plan system

NDefines.NMilitary.PLAN_NEIGHBORING_ENEMY_PROVINCE_FACTOR = 0.35  -- vanilla 0.7 | When calculating the importance of provinces, it takes number of enemy provinces into account, factored by this | [BIC]
NDefines.NMilitary.PLAN_SHARED_FRONT_PROV_IMPORTANCE_FACTOR = 0.65  -- vanilla 0.8 | If fornt orders share end provinces, they should each have a somewhat reduced prio due to it being shared.
NDefines.NMilitary.PLAN_PROVINCE_VP_PORT_FACTOR = 0.25  -- vanilla 0.25

NDefines.NMilitary.MIN_VP_NEEDED_FOR_DEFENSE_ORDER_ASSIGNMENTS = 1.0  -- vanilla 1.0 | For area devense VP orders, ignore provinces with VP <= this value

NDefines.NMilitary.PLAN_PROVINCE_LOW_VP_DEFENSE_THRESHOLD = 2.0  -- vanilla 2.0 | For area defense VP orders, what are the thresholds for "low", "medium" and "high" VP values
NDefines.NMilitary.PLAN_PROVINCE_MEDIUM_VP_DEFENSE_THRESHOLD = 8.0  -- vanilla 8.0 | see above
NDefines.NMilitary.PLAN_PROVINCE_HIGH_VP_DEFENSE_THRESHOLD = 25.0  -- vanilla 25.0 | see above
NDefines.NMilitary.PLAN_PROVINCE_LOW_VP_DEFENSE_IMPORTANCE = 2.0  -- vanilla 2.0 | For area defense VP orders, use this value for relative importance
NDefines.NMilitary.PLAN_PROVINCE_MEDIUM_VP_DEFENSE_IMPORTANCE = 5.0  -- vanilla 5.0 | see above
NDefines.NMilitary.PLAN_PROVINCE_HIGH_VP_DEFENSE_IMPORTANCE = 10.0  -- vanilla 10.0 | see above
NDefines.NMilitary.PLAN_PROVINCE_CAPITAL_DEFENSE_IMPORTANCE = 50.0  -- vanilla 50.0 | For area defense VP orders, boost importance value with this if it's the capital

NDefines.NMilitary.PLAN_PORVINCE_PORT_BASE_IMPORTANCE = 8.0  -- vanilla 12.0 | Added importance for area defense province with a port | [FAI]
NDefines.NMilitary.PLAN_PORVINCE_PORT_LEVEL_FACTOR = 2.5  -- vanilla 1.5 | Bonus factor for port level | [FAI]
NDefines.NMilitary.PLAN_PORVINCE_AIRFIELD_BASE_IMPORTANCE = 2.0  -- vanilla 3.0 | Added importance for area defense province with air field
NDefines.NMilitary.PLAN_PORVINCE_AIRFIELD_POPULATED_FACTOR = 1.5  -- vanilla 1.5 | Bonus factor when an airfield has planes on it
NDefines.NMilitary.PLAN_PORVINCE_RESISTANCE_BASE_IMPORTANCE = 0.0  -- vanilla 10.0 | Used when calculating the calue of defense area provinces for the battle plan system (factored by resistance level)
NDefines.NMilitary.PLAN_AREA_DEFENSE_HAS_RAIL_IMPORTANCE = 1.5  -- vanilla 1.5 | Used when calculating the value of defense area provinces for the battle plan system
NDefines.NMilitary.PLAN_AREA_DEFENSE_HAS_SUPPLY_NODE = 14.0  -- vanilla 20.0 | Used when calculating the value of defense area provinces for the battle plan system
NDefines.NMilitary.PLAN_AREA_DEFENSE_FACILITY = 15.0  -- vanilla 15.0 | Used when calculating the value of defense area provinces for the battle plan system

NDefines.NMilitary.PLAN_AREA_DEFENSE_ENEMY_CONTROLLER_SCORE = 15.0  -- vanilla 25.0 | Score applied to provinces in the defense area order controlled by enemies
NDefines.NMilitary.PLAN_AREA_DEFENSE_ENEMY_UNIT_FACTOR = -2.0  -- vanilla -2.0 | Factor applied to province score in area defense order per enemy unit in that province
NDefines.NMilitary.PLAN_AREA_DEFENSE_FORT_IMPORTANCE = 0.25  -- vanilla 0.25 | Used when calculating the value of defense area provinces for the battle plan system, works as multipliers on the rest
NDefines.NMilitary.PLAN_AREA_DEFENSE_COASTAL_FORT_IMPORTANCE = 3.0  -- vanilla 3.0 | Used when calculating the value of defense area provinces for the battle plan system
NDefines.NMilitary.PLAN_AREA_DEFENSE_COAST_NO_FORT_IMPORTANCE = 1.1  -- vanilla 1.1 | Used when calculating the value of defense area provinces for the battle plan system

 -- Unit stickiness and distribution
NDefines.NMilitary.PLAN_STICKINESS_FACTOR = 95.0  -- vanilla 100.0 | Factor used in unitcontroller when prioritizing units for locations
-- [v12] not in the 1.20 00_defines.lua, did nothing: NDefines.NMilitary.PLAN_STICKINESS_IGNORE_STACK_LIMIT = 1          -- vanilla 0 | [FAI] players can override stack limit priority

NDefines.NMilitary.PLAN_PROVINCE_PRIO_DISTRIBUTION_MIN = 0.7  -- vanilla 0.7 | Lowest fraction of divisions that will be distributed based on province priority
NDefines.NMilitary.PLAN_PROVINCE_PRIO_DISTRIBUTION_MAX = 1.0  -- vanilla 1.0 | Highest fraction of divisions that will be distributed based on province priority
NDefines.NMilitary.PLAN_PROVINCE_PRIO_DISTRIBUTION_DPP_HIGH = 4.0  -- vanilla 3.0 | At what divisions per province should we use PLAN_PROVINCE_PRIO_DISTRIBUTION_MIN
NDefines.NMilitary.PLAN_PROVINCE_PRIO_DISTRIBUTION_DPP_LOW = 1.5  -- vanilla 2.0 | At what divisions per province should we use PLAN_PROVINCE_PRIO_DISTRIBUTION_MAX

 -- Supply check per execution mode (careful/balanced/rush/skip/weak rush)
NDefines.NMilitary.PLAN_EXECUTE_SUPPLY_CHECK = { 1.0, 0.2, 0.0, 1.0, 0.1 }  -- vanilla { 1.0, 0.0, 0.0, 1.0, 0.0 } | for each execution mode how careful should we be with supply (1.0 means full required supply available, zero is no limit). | [v7] was { 1.0, 0.5, 0.2, 1.0, 0.35 }: balanced attacks needed half supply, which froze low-supply fronts such as China

NDefines.NMilitary.PLAN_MAX_PROGRESS_TO_JOIN = 0.6  -- vanilla 0.50 | If Lower progress than this, probably needs support | [v13] was 0.35: keep joining a battle for longer; also affects player battle plans
NDefines.NMilitary.PLAN_PORVINCE_AIRFIELD_LEVEL_FACTOR = 0.25  -- vanilla 0.25 | Bonus factor for airfield level

 -- =====================================================================================
 -- FORT AVOIDANCE & AGGRESSION BALANCE
 -- =====================================================================================
--NDefines.NAI.ATTACK_HEAVILY_DEFENDED_LIMIT = 0.8  -- vanilla 0.5 | AI will not launch attacks against heavily defended fronts unless they consider to have this level of advantage (1.0 = 100%)
NDefines.NAI.PLAN_VALUE_FORTIFICATION_LEVEL_MAX_PENALTY = -0.6  -- vanilla -0.5 | --Max plan value penalty from fortification. This is scaled by number of provinces along a frontline, over the number which exceed the fort value value above
NDefines.NAI.FORT_LEVEL_TO_CONSIDER_HIGHLY_FORTIFIED = 1  -- vanilla 1 | Provinces above this level of fortification will be considered highly fortified by plan evaluation | [FAI]
-- [v3] removed duplicate (the real key is NAI.MICRO_POCKET_SIZE, set above): NDefines.NMilitary.MICRO_POCKET_SIZE = 8  -- vanilla 4 | Pockets with a size equal to or lower than this will be mocroed by the AI, for efficiency. | [FAI]

NDefines.NAI.PLAN_ACTIVATION_SUPERIORITY_AGGRO = 1.5  -- vanilla 1.0 | How aggressive a country is in activating a plan based on how superiour their force is. | [v3] was 6.0: plans no longer fire on thin superiority | [v7] 2.0 -> 3.0: plans activate on a smaller edge again | [v13] was 3.0: use more of the planning bonus before attacking
NDefines.NAI.PLAN_VALUE_TO_EXECUTE = -0.35  -- vanilla -0.5 | AI will typically avoid carrying out a plan it below this value (0.0 is considered balanced). | [v12] press execute on plans down to -0.35 (was -0.15: the game almost never pressed)
NDefines.NAI.SCARY_LEVEL_AVERAGE_DEFENSE = -0.6  -- vanilla -0.7 | average front defense modifier to make it consider it as a PITA to go for

 -- =====================================================================================
 -- DESPERATE AI BEHAVIOR
 -- =====================================================================================
NDefines.NAI.DESPERATE_AI_MIN_UNIT_ASSIGN_TO_ESCAPE = 4  -- vanilla 0 | AI will assign at least this amount of units to break from desperate situations
NDefines.NAI.DESPERATE_AI_WEAK_UNIT_STR_LIMIT = 0.7  -- vanilla 0.35 | ai will increase number of units assigned to break from desperate situations when units are start falling lower than this str limit
NDefines.NAI.DESPERATE_AI_MIN_ORG_BEFORE_ATTACK = 0.35  -- vanilla 0.3 | ai will wait for this much org to attack an enemy prov in desperate situations
NDefines.NAI.DESPERATE_AI_MIN_ORG_BEFORE_MOVE = 0.15  -- vanilla 0.06 | ai will wait for this much org to move in desperate situations
NDefines.NAI.DESPERATE_ATTACK_WITHOUT_ORG_WHEN_NO_ORG_GAIN = 48  -- vanilla 120 | if ai can't regain enough org to attack in this many hours, it will go truly desperate and attack anyway (still has to wait for move org)

 -- =====================================================================================
 -- COMBAT EVALUATION & TARGETING
 -- =====================================================================================
NDefines.NMilitary.COMBAT_VALUE_ORG_IMPORTANCE = 1.1  -- vanilla 1 | Multiplier on TotalOrganisation when determining the combat value of a division | [FAI]
NDefines.NMilitary.COMBAT_VALUE_STR_IMPORTANCE = 1.0  -- vanilla 1 | Multiplier on TotalStrength when determining the combat value of a division
NDefines.NMilitary.SOFT_ATTACK_TARGETING_FACTOR = 1.15  -- vanilla 1.0 | How much we care about potential soft attacks when evaluating priority combat target | [FAI]
NDefines.NMilitary.HARD_ATTACK_TARGETING_FACTOR = 1.35  -- vanilla 1.2 | How much we care about potential hard attacks when evaluating priority combat target | [FAI]

NDefines.NAI.RESERVE_TO_COMMITTED_BALANCE = 0.5  -- vanilla 0.3 | How many reserves compared to number of committed divisions in a combat (1.0 = as many as reserves as committed) | [FAI] | [v13] was 0.2: reinforce big battles more readily

 -- =====================================================================================
 -- ENCIRCLEMENT DISCOVERY
 -- =====================================================================================
NDefines.NAI.HOURS_BETWEEN_ENCIRCLEMENT_DISCOVERY = 24  -- vanilla 72 | Per army, interval in hours between refresh of which provinces it considers make up potential encirclement points | [FAI] [BUG FIX]

 -- =====================================================================================
 -- DIVISION ROLE MATCHING
 -- =====================================================================================
NDefines.NAI.DIVISION_MATCH_ROLE_BOOST_FACTOR = 1.5  -- vanilla 1.2 | When finding closest matching existing template to a target template, boost the score by this much if the template also has the correct role | [FAI]

 -- =====================================================================================
 -- UNIT ASSIGNMENT & FRONT REASSIGNMENT
 -- =====================================================================================
--NDefines.NAI.REVISITED_PROV_BOOST_FACTOR = 9  -- vanilla 4 | When the AI picks units for a front, it prioritises units already nearby. | [FAI]
NDefines.NAI.REASSIGN_TO_ANOTHER_FRONT_IF_IN_COMBAT_FACTOR = 0.1  -- vanilla 0.2 | Factor for reassigning to another front if in combat. 0.0 < X < 1.0 means reluctant, X > 1.0 means want to. | [v4] units in contact are rarely pulled out
NDefines.NAI.REASSIGN_TO_ANOTHER_FRONT_FACTOR = 0.4  -- vanilla 0.5 | Factor for reassigning to another front. 0.0 < X < 1.0 means reluctant, X > 1.0 means want to. | [FAI]
NDefines.NAI.PLAN_VALUE_BONUS_FOR_MOVING_UNITS = 0.45  -- vanilla 0.35 | AI plans gets a bonus when units are not moving and ready to fight | [FAI]
--NDefines.NAI.AI_PREFERRED_TACTIC_WEEKLY_CHANGE_CHANCE = 0.10  -- vanilla 0.05 | Chance for AI to select a new preferred tactic if they don't have one selected | [FAI]
--NDefines.NAI.FRONT_REASSIGN_DISTANCE = 250.0                       -- vanilla 250.0

 -- =====================================================================================
 -- LEADER ASSIGNMENT — GENERAL SCORING
 -- =====================================================================================
NDefines.NAI.ARMY_LEADER_ASSIGN_EMPTYNESS_MALUS = 0.3  -- vanilla 0.2 | Factor for avoiding assigning leaders that can lead large armies to small armies (a value of 0.2 reduces the score by max 20 %) | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_ARMY_ARMOR_SPEED_FACTOR = 30.0  -- vanilla 20.0 | Importance of general's ARMY_ARMOR_SPEED_FACTOR modifier (proportional to armor ratio in the army) | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_ARMY_ARMOR_ATTACK_FACTOR = 30.0  -- vanilla 20.0 | Importance of general's ARMY_ARMOR_ATTACK_FACTOR modifier (proportional to armor ratio in the army) | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_BOOST_ARMOR_SKILL = 25.0  -- vanilla 20.0 | Importance of general's trait where armor skill is boosted, e.g. armor_officer which boosts panzer_leader (proportional to armor ratio in the army) | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_ARMOR_LEADER_IF_NO_ARMOR = -1.0  -- vanilla -0.5 | Avoid assigning a general with armor skills to an army with no armor (can be negative) | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_AMPHIBIOUS_INVASION = 6.0  -- vanilla 1.0 | If involved in invasion, importance of general's AMPHIBIOUS_INVASION modifier | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_NAVAL_INVASION_PREPARATION = 6.0  -- vanilla 1.0 | If involved in invasion, importance of general's NAVAL_INVASION_PREPARATION modifier | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_KEEP_CURRENT_LEADER_FACTOR = 2.0  -- vanilla 1.2 | Boosts the score for keeping the current leader. Value > 1.0 favors the current leader. | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_DONT_STEAL_OTHER_FACTOR = 0.25  -- vanilla 0.75 | Reduces the score for leaders assigned elsewhere. Value < 1.0 discourages reassigning these leaders. | [FAI]

 -- Leader skill weighting
NDefines.NAI.ARMY_LEADER_ASSIGN_OVERALL_SKILL_FACTOR = 60  -- vanilla 50 | This times general's overall skill is added to score | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_ATTACK_SKILL_FACTOR = 25  -- vanilla 20 | This times general's attack skill is added to score | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_DEFENSE_SKILL_FACTOR = 15  -- vanilla 10 | This times general's defense skill is added to score | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_LOGISTICS_SKILL_FACTOR = 15  -- vanilla 7 | This times general's logistics skill is added to score | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_PLANNING_SKILL_FACTOR = 12  -- vanilla 7 | This times general's planning skill is added to score | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_PLANNING_SPEED = 0.20  -- vanilla 0.1 | Importance of general's PLANNING_SPEED modifier | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_SUPPLY_CONSUMPTION_FACTOR = 2.0  -- vanilla 1.0 | Importance of general's SUPPLY_CONSUMPTION_FACTOR modifier | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_OUT_OF_SUPPLY_FACTOR = 2.0  -- vanilla 1.0 | Importance of general's OUT_OF_SUPPLY_FACTOR modifier | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_XP_GAIN_FACTOR = 3.0  -- vanilla 2.0 | Importance of general's XP_GAIN_FACTOR modifier | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_NR_TRAITS = 7  -- vanilla 5 | This times general's nr of active traits is added to score | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_TERRAIN_FACTOR = 0.4  -- vanilla 0.2 | Importance of general's terrain skills | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_WINTER_ATTRITION_FACTOR = 2.0  -- vanilla 1.0 | Importance of general's WINTER_ATTRITION_FACTOR modifier | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_OVERCAPACITY = -300  -- vanilla -200 | Score for assigning leader to a too large army | [FAI]

 -- Defensive-specific leader scoring
NDefines.NAI.ARMY_LEADER_ASSIGN_DEFENSE_OVERALL_SKILL_FACTOR = 15  -- vanilla 10 | If defensive army, this times general's overall skill is added to score | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_DEFENSE_DEFENSE_SKILL_FACTOR = 30  -- vanilla 20 | If defensive army, this times general's defense skill is added to score | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_DEFENSE_LOGISTICS_SKILL_FACTOR = 6  -- vanilla 3 | If defensive army, this times general's logistics skill is added to score | [FAI]
NDefines.NAI.ARMY_LEADER_ASSIGN_DEFENSE_PLANNING_SKILL_FACTOR = 5  -- vanilla 3 | If defensive army, this times general's planning skill is added to score | [FAI]

 -- =====================================================================================
 -- AI FORCE CONCENTRATION (AIFC)
 -- =====================================================================================
---THE PEEEEER
NDefines.NAI.AIFC_UPDATE_FREQUENCY_DAYS = 3			-- vanilla 5

NDefines.NAI.AIFC_UNIT_NUDGE_FREQUENCY_DAYS = 15  -- vanilla 15 | [v3] namespace fixed (was missing NAI, never applied) | [v4] back to vanilla: v3 made the old 8 load for the first time and divisions were swapped out of line too often

NDefines.NAI.AIFC_PATH_MAX_COST = 7.0  -- | [v13] was 5: vanilla reach; higher can stutter
NDefines.NAI.AIFC_TARGET_SUPPLY_HUB_BASE_SCORE = 25.0
NDefines.NAI.AIFC_TARGET_NAVAL_BASE_BASE_SCORE = 15.0
NDefines.NAI.AIFC_TARGET_NAVAL_BASE_SCORE_PER_LEVEL = 2.0
NDefines.NAI.AIFC_PATH_COST_TRN_MOUNTAINS = 3.5  -- | [v13] was 1.5: go around mountains
NDefines.NAI.AIFC_PATH_COST_TRN_MARSH = 3.5  -- | [v13] was 1.5: go around marsh
NDefines.NAI.AIFC_PATH_COST_TRN_PLAINS = 0.8  -- | [v13] was 1.2: reach deeper over open ground
NDefines.NAI.AIFC_PATH_COST_TRN_FOREST = 1.3  -- | [v13] was 1.5: go around forest
NDefines.NAI.AIFC_PATH_COST_TRN_URBAN = 1.00
NDefines.NAI.AIFC_PATH_COST_ADJ_RIVER = 2.0  -- | [v13] was 1.5: avoid river crossings
NDefines.NAI.AIFC_PATH_COST_ADJ_RIVER_LARGE = 3.0  -- | [v13] was 2: avoid large river crossings
NDefines.NAI.AIFC_PATH_COST_RAILWAY_CONNECTION = 0.7  -- | [v13] was 0.90: follow railways, so supply can follow
NDefines.NAI.AIFC_PATH_COST_HAS_SUPPLY_HUB = 0.5  -- | [v13] was 0.70: route through supply hubs

NDefines.NAI.AIFC_TARGET_SHORT_PATH_PENALTY_FACTOR = 0.1


NDefines.NAI.AIFC_REFRESH_NEED_PER_DAY = 1.0  -- | [v13] was 2.0: do not abandon a target too fast
NDefines.NAI.AIFC_FRESHNESS_BASE_VALUE = 55.0  -- [merge] 45 is the old 1.17.3 vanilla; real 1.20.2 vanilla is 55 (before: 45.0)
NDefines.NAI.AIFC_REFRESH_NEED_SUPPLY_FACTOR_PER_DAY = 1.2  -- [merge] was 1.0, vanilla 0.8: an out-of-supply spearhead gives up sooner (before: 1.0)
NDefines.NAI.AIFC_FRESHNESS_ADD_ON_PROGRESS = 20.0  --.25	-- Increase freshness value with this when we advance a province along the target path | [v13] was 10.0: a spearhead that advances keeps going
NDefines.NAI.AIFC_ACTIVATE_AVG_ORG_RATIO_THRESHOLD = 0.35  -- [merge] was 0.5, vanilla 0.2: no push on 20% org, but not switched off after one battle (before: 0.5)
NDefines.NAI.AIFC_OFFENSIVE_DEACTIVATION_DAYS_THRESHOLD = 5            --5 -- Deactivate the offensive order only if the conditions have been unfulfilled for this many days.

NDefines.NAI.AIFC_CA_DIVISIONS_PER_PROVINCE = 2  -- | [v13] was 2.0: narrower, denser spearhead
NDefines.NAI.AIFC_UNIT_RATIO_BASE = 0.25  --.15 -- After fulfilling minimum front unit needs, this ratio of the "extra"/desired units can be allocated to AI force concentration duty | [v13] was 0.10: bigger strike groups; mod strategies add 0.15 on top

 -- =====================================================================================
 -- THEATRE GENERATION, MERGING & UNIT DISTRIBUTION
 -- =====================================================================================
NDefines.NAITheatre.AI_THEATRE_AI_FRONT_MIN_DESIRED_RATIO = 0.18  -- vanilla 0.18 | Fronts are sorted based on priority, we nudge unit demand based on this sorting, the higher the value the more units the most important front gets | [FAI v2] 0.65->0.45: primary cause of the ally-border starvation bug (Barbarossa via Hungary/Romania) -- top front was hoovering everything. Still 2.5x vanilla concentration
NDefines.NAITheatre.AI_THEATRE_DISTRIBUTION_MAX_SCORE = 250000  -- vanilla 250000 | Max Score that a unit can have when being distributed to ai fronts, higher value means more granularity in score changes, lower values means less variation in where units can go | [FAI] | [v3] was 2.4: restores vanilla scoring granularity
NDefines.NAITheatre.AI_THEATRE_DISTRIBUTION_PERCENTAGE_OF_MINIMUM_UNITS_TO_KEEP = 1.0  -- vanilla 1.0 | How much should a frontline adheer to its minimum unit demand, when removing/reassigning units | [FAI] | [v3] was 0.35: fronts keep their minimum garrison | [v4] back to vanilla: a front never gives units away below its minimum, so a swap cannot leave it empty
NDefines.NAITheatre.AI_THEATRE_DISTRIBUTION_SAME_THEATRE_SCORE_MODIFIER = 1.5  -- [merge] was 0.30, real 1.20.2 vanilla 1.0: local divisions beat cross-map transfers (before: 0.30)

NDefines.NAITheatre.AI_THEATRE_GENERATION_MINIMUM_STATE_COUNT = 4  -- vanilla 3 | Small Theatres - Minimum state count for a theatre | [FAI]
NDefines.NAITheatre.AI_THEATRE_GENERATION_MAX_DISTANCE_TO_MERGE = 250  -- vanilla 200 | Small Theatres - Dont merge with too far away theatres, higher value means less merging will occur | [FAI]
NDefines.NAITheatre.AI_THEATRE_BREAKDOWN_MAX_DISTANCE_TO_MERGE = 350  -- vanilla 200 | Dont merge with too far away theatres, higher value means less merging will occur | [FAI]
NDefines.NAITheatre.AI_THEATRE_GENERATION_BORDER_SIZE_RESTRICTION = 9  -- vanilla 7 | Theatres are generated based off borders, Higher value means larger theatres | [FAI]

NDefines.NAITheatre.AI_THEATRE_DISTRIBUTION_MAX_PERCENT_UNMET_DEMAND_PER_FRONT = 0.25  -- vanilla 0.5 | Percentage of how much fronts should request from other lower priority fronts, 0 means once a front gets hold of a unit it stays there forever until its demand is reduced, controlls shuffling of units. | [FAI v2] 0.2->0.35: ally-border fronts are created AT wardec, after the main front owns all units -- at 0.2 they could never pull any away. Still below vanilla to avoid shuffle-thrash | [v4] was 0.5: high-priority fronts pull fewer units off quieter fronts that are still in contact
NDefines.NAITheatre.AI_THEATRE_SUPPLY_CRISIS_LIMIT = 0.25  -- vanilla 0.1 | If a unit is standing in an area with this supply ratio it will try to escape

 -- =====================================================================================
 -- AREA DEFENSE
 -- =====================================================================================
NDefines.NAI.AREA_DEFENSE_BASE_IMPORTANCE = 30  -- vanilla 30 | Area defense order base importance value (used for determining order of troop selections)
NDefines.NAI.AREA_DEFENSE_CIVIL_WAR_IMPORTANCE = 30  -- vanilla 30 | Area defense order importance value when a country is in a civil war as target or revolter.
NDefines.NAI.AREA_DEFENSE_IMPORTANCE_FACTOR = 1.0  -- vanilla 1.0 | used to balance defensive area importance vs other fronts | [BIC]
NDefines.NAI.STATE_CONTROL_FOR_AREA_DEFENSE = 0.2  -- vanilla 0.4 | To avoid AI sending area defense to area with very little foothold | [BIC] | [v3] was 1.0: area defense can go to partly held states

 -- Default area defense settings
NDefines.NAI.AREA_DEFENSE_SETTING_VP = true  -- vanilla false
NDefines.NAI.AREA_DEFENSE_SETTING_PORTS = true  -- vanilla true
NDefines.NAI.AREA_DEFENSE_SETTING_AIRBASES = true  -- vanilla false
NDefines.NAI.AREA_DEFENSE_SETTING_BORDERS = false  -- vanilla false
NDefines.NAI.AREA_DEFENSE_SETTING_FORTS = false  -- vanilla false
NDefines.NAI.AREA_DEFENSE_SETTING_COASTLINES = true  -- vanilla true
NDefines.NAI.AREA_DEFENSE_SETTING_RAILWAYS = false  -- vanilla false
NDefines.NAI.AREA_DEFENSE_SETTING_FACILITY = false  -- vanilla false

NDefines.NAI.AREA_DEFENSE_MINCAP_MAX_CAPITAL_DEFENSE = 100  -- vanilla 100 | MaxUnits for capital defense is at least this. (basically use capital defense as a buffer if we have "too many units")
NDefines.NAI.AREA_DEFENSE_MINCAP_DESIRED_CAPITAL_DEFENSE = 8  -- vanilla 5 | DesiredUnits for capital defense is at least this.
NDefines.NAI.AREA_DEFENSE_MINCAP_MAX_HOME_AREA = 10  -- vanilla 10 | MaxUnits for home area is at least this.
NDefines.NAI.AREA_DEFENSE_MINCAP_DESIRED_HOME_AREA = 3  -- vanilla 3 | DesiredUnits for home area is at least this.

 -- Min/desired/max weights for area defense (array values: { min, desired, max })
NDefines.NAI.AREA_DEFENSE_CAPITAL_PEACE_VP_WEIGHT = { 1.0, 1.0, 1.0 }  -- vanilla { 1.0, 1.0, 1.0 }
NDefines.NAI.AREA_DEFENSE_CAPITAL_VP_WEIGHT = { 0.75, 1.25, 2.25 }  -- vanilla { 0.0, 1.0, 2.0 } | [FAI]
NDefines.NAI.AREA_DEFENSE_HOME_VP_WEIGHT = { 0.02, 0.75, 1.20 }  -- vanilla { 0.0, 0.5, 1.0 } | [FAI]
NDefines.NAI.AREA_DEFENSE_OTHER_VP_WEIGHT = { 0.0, 0.0, 1.0 }  -- vanilla { 0.0, 0.0, 1.0 }

NDefines.NAI.AREA_DEFENSE_CAPITAL_PEACE_COAST_WEIGHT = { 0.0, 0.1, 0.2 }  -- vanilla { 0.0, 0.0, 0.0 }
NDefines.NAI.AREA_DEFENSE_CAPITAL_COAST_WEIGHT = { 0.0, 0.2, 0.6 }  -- [merge] was { 0.0, 0.20, 0.45 }, vanilla { 0.0, 0.2, 0.7 } (before: { 0.0, 0.20, 0.45 })
NDefines.NAI.AREA_DEFENSE_HOME_COAST_WEIGHT = { 0.0, 0.1, 0.35 }  -- [merge] was { 0.0, 0.08, 0.18 }, vanilla { 0.0, 0.1, 0.5 }: more coast guard vs landings (before: { 0.0, 0.08, 0.18 })
NDefines.NAI.AREA_DEFENSE_OTHER_COAST_WEIGHT = { 0.0, 0.03, 0.08 }  -- vanilla { 0.0, 0.0, 0.0 } | [FAI]

NDefines.NAI.AREA_DEFENSE_CAPITAL_PEACE_BASE_WEIGHT = { 0.2, 1.0, 1.0 }  -- vanilla { 0.0, 0.0, 0.0 }
NDefines.NAI.AREA_DEFENSE_CAPITAL_BASE_WEIGHT = { 0.25, 1.30, 1.80 }  -- vanilla { 0.5, 1.0, 1.5 } | [FAI]
NDefines.NAI.AREA_DEFENSE_HOME_BASE_WEIGHT = { 0.10, 1.20, 1.40 }  -- vanilla { 0.5, 1.0, 1.0 } | [FAI]
NDefines.NAI.AREA_DEFENSE_OTHER_BASE_WEIGHT = { 0.0, 0.10, 0.30 }  -- vanilla { 0.5, 0.5, 1.0 } | [FAI]

 -- Unit cap factors per order type
NDefines.NAI.MAX_UNITS_FACTOR_AREA_ORDER = 0.95  -- vanilla 0.75 | Factor for max number of units to assign to area defense orders | [FAI]
NDefines.NAI.DESIRED_UNITS_FACTOR_AREA_ORDER = 0.75  -- vanilla 0.7 | Factor for desired number of units to assign to area defense orders | [FAI]
NDefines.NAI.MIN_UNITS_FACTOR_AREA_ORDER = 0.55  -- vanilla 1.0 | Factor for min number of units to assign to area defense orders | [FAI]

NDefines.NAI.MAX_UNITS_FACTOR_FRONT_ORDER = 1.2  -- vanilla 1.0 | Factor for max number of units to assign to area front orders
NDefines.NAI.DESIRED_UNITS_FACTOR_FRONT_ORDER = 1.2  -- vanilla 1.1 | Factor for desired number of units to assign to area front orders
NDefines.NAI.MIN_UNITS_FACTOR_FRONT_ORDER = 1.2  -- vanilla 1.0 | Factor for min number of units to assign to area front orders

NDefines.NAI.MAX_UNITS_FACTOR_INVASION_ORDER = 1.5  -- vanilla 1.0 | Factor for max number of units to assign to naval invasion orders
NDefines.NAI.DESIRED_UNITS_FACTOR_INVASION_ORDER = 1.5  -- vanilla 1.0 | Factor for desired number of units to assign to naval invasion orders | [FAI]
NDefines.NAI.MIN_UNITS_FACTOR_INVASION_ORDER = 1.2  -- vanilla 1.0 | Factor for min number of units to assign to naval invasion orders | [FAI]

 -- =====================================================================================
 -- AIR AI — GENERAL
 -- =====================================================================================
NDefines.NAir.AI_ALLOWED_PLANES_KEPT_IN_RESERVE = 0.0  -- vanilla 0.10 | --AI allowed planes is reduced by this percentage. Overflow will be distributed to the next valid order. Worst case, this will result in this % of planes no being assigned any order.
NDefines.NAI.DAYS_BETWEEN_AIR_PRIORITIES_UPDATE = 2  -- vanilla 4 | Amount of days between air ai updates priorities for air wings ( from 1 to N ) | [FAI]
NDefines.NAI.MAX_AIR_REGIONS_TO_CARE_ABOUT = 10  -- vanilla 6 | Number of regions we'll consider when trying to split planes a bit. Split is NOT equal, just a guide, leftovers still applied elsewhere if needed | [FAI]

NDefines.NAI.AIR_SCORE_DISTANCE_IMPACT = 0.5  -- vanilla 0.3 | Effect of distance applied to the score calculations | [BIC]
NDefines.NAI.LAND_COMBAT_GUIDE_DISTANCE = 270.0  -- vanilla 290.0 | Distance within whch we'll care a bit more about sending planes regardless of whether our boiz are dying | [BIC]
NDefines.NAI.AI_AIR_MISSION_COVERAGE_TO_STAY_PUT = 0.66  -- vanilla 0.5 | AI will not rebase air wings on missions if their new mission target exceeds this percentage of region coverage | [BIC]
NDefines.NAI.AI_FRACTION_OF_FIGHTERS_RESERVED_FOR_INTERCEPTION = 0.25  -- vanilla 0.25 | --Percentage of fighters we reserve for interception vs AS | [BIC]
NDefines.NAI.MIN_ALLIED_DEFENSE_FACTOR_AIRWING_REQUESTS = 0.75  -- vanilla 0.07 | Airwing requests will be factored by a minimum of this when comparing own vs friendly troops in area | [BIC]
NDefines.NAI.AIR_SUPERIORITY_FOR_FRIENDLY_CAS_RATIO = 0.75  -- vanilla 0.75 | Demand at least this proportion of our cas planes as air superiority regardless of other needs | [BIC]

 -- =====================================================================================
 -- AIR AI — LAND DEFENSE
 -- =====================================================================================
-- [v12] not in the 1.20 00_defines.lua, did nothing: NDefines.NAI.LAND_DEFENSE_INTERSEPTORS_PER_BOMBERS = 1.0           -- vanilla 1.0
-- [v12] not in the 1.20 00_defines.lua, did nothing: NDefines.NAI.LAND_DEFENSE_INTERSEPTORS_PER_PLANE = 0               -- vanilla 0
NDefines.NAI.LAND_DEFENSE_MIN_FACTORIES_FOR_AIR_IMPORTANCE = 0  -- vanilla 5 | If amount of factories is less importance of factories won't apply | [BIC]
NDefines.NAI.LAND_DEFENSE_RAID_IMPORTANCE = 500  -- vanilla 500 | Strategic importance of detected raids targetting us | [BIC]
NDefines.NAI.LAND_DEFENSE_FIGHERS_PER_RAID = 100  -- vanilla 100 | Amount of air superiority planes requested per detected raid targetting us | [BIC]
NDefines.NAI.LAND_DEFENSE_INTERCEPTORS_PER_RAID = 100  -- vanilla 100 | Amount of interceptor planes requested per detected raid targetting us | [BIC]
NDefines.NAI.LAND_DEFENSE_SAM_MISSILE_IMPORTANCE_FACTOR = 0.2  -- vanilla 0.2 | Importance factor of using sam missiles for regions strategic importance. Higher value will increase the usage | [BIC]
NDefines.NAI.LAND_COMBAT_MISSILE_IMPORTANCE_FACTOR = 1.5  -- vanilla 1.5 | Importance factor of using missiles for regions strategic importance. Higher value will increase the usage | [BIC]

 -- Requested air wings for land defense
NDefines.NAI.LAND_DEFENSE_FIGHERS_PER_PLANE = 1.0  -- vanilla 1.8 | Amount of air superiority planes requested per enemy plane
NDefines.NAI.LAND_DEFENSE_INTERCEPTORS_PER_BOMBERS = 1.5  -- vanilla 0.8 | Amount of interceptor planes requested per enemy bomber | [BIC]
NDefines.NAI.LAND_DEFENSE_INTERCEPTORS_PER_PLANE = 0.5  -- vanilla 0.1 | Amount of interceptor planes requested per enemy plane (non bomber) | [BIC]

 -- Land defense regional importance scores
NDefines.NAI.LAND_DEFENSE_AIR_SUPERIORITY_IMPORTANCE = 5  -- vanilla 1.5 | Strategic importance of air superiority ( amount of enemy planes in area ) | [BIC]
NDefines.NAI.LAND_DEFENSE_CIVIL_FACTORY_IMPORTANCE = 3  -- vanilla 50 | Strategic importance of civil factories | [BIC]
NDefines.NAI.LAND_DEFENSE_MILITARY_FACTORY_IMPORTANCE = 3  -- vanilla 70 | Strategic importance of military factories | [BIC]
NDefines.NAI.LAND_DEFENSE_NAVAL_FACTORY_IMPORTANCE = 2  -- vanilla 30 | Strategic importance of naval factories | [BIC]
NDefines.NAI.LAND_DEFENSE_SUPPLY_HUB_IMPORTANCE = 1  -- vanilla 4 | Strategic importance of supply hubs | [BIC]
NDefines.NAI.LAND_DEFENSE_AA_IMPORTANCE_FACTOR = 0.1  -- vanilla 1.0 | Factor of AA influence on strategic importance ( 0.0 - 1.0 ) | [BIC]
NDefines.NAI.LAND_DEFENSE_INFRA_IMPORTANCE_FACTOR = 0.1  -- vanilla 0.5 | Factor of infrastructure influence on strategic importance ( 0.0 - 1.0 ) | [BIC]
NDefines.NAI.LAND_DEFENSE_IMPORTANCE_SCALE = 2.5  -- vanilla 3.0 | Lend defence total importance scale (every land defence score get's multiplied by it) | [BIC]

 -- =====================================================================================
 -- AIR AI — GROUND SUPPORT (CAS)
 -- =====================================================================================
NDefines.NAI.LAND_COMBAT_CAS_PER_ENEMY_ARMY = 40  -- vanilla 30 | Amount of CAS planes requested per enemy division | [BIC]
NDefines.NAI.LAND_COMBAT_FIGHTERS_PER_PLANE = 1.25  -- vanilla 1.0 | Amount of air superiority planes requested per enemy plane | [BIC]
NDefines.NAI.LAND_COMBAT_INTERCEPT_PER_PLANE = 0  -- vanilla 0.25 | Amount of interception planes requested per enemy plane | [BIC]
NDefines.NAI.LAND_COMBAT_ANTI_LOGISTICS_PER_ENEMY_ARMY = 1  -- vanilla 0.1 | Amount of CAS planes requested per enemy army for anti-logistics | [BIC]
NDefines.NAI.LAND_COMBAT_CAS_PER_COMBAT = 20  -- vanilla 60 | Amount of CAS requested per combat | [BIC]
NDefines.NAI.LAND_COMBAT_BOMBERS_PER_LAND_FORT_LEVEL = 70  -- vanilla 6 | Amount of bomber planes requested per enemy land fort level | [BIC]
NDefines.NAI.LAND_COMBAT_BOMBERS_PER_COASTAL_FORT_LEVEL = 50  -- vanilla 6 | Amount of bomber planes requested per enemy coastal fort level | [BIC]
NDefines.NAI.LAND_COMBAT_MIN_EXCORT_PLANES = 100  -- vanilla 80 | Min amount of planes requested to excort operations | [BIC]
NDefines.NAI.LAND_COMBAT_CAS_PLANES_PER_ENEMY_ARMY_LIMIT = 300  -- vanilla 200 | Limit of CAS planes requested by enemy armies | [FAI]

 -- Ground support regional importance scores
NDefines.NAI.LAND_COMBAT_AIR_SUPERIORITY_IMPORTANCE = 0.4  -- vanilla 0.40 | Strategic importance of air superiority ( amount of enemy planes in area ) | [BIC]
NDefines.NAI.LAND_COMBAT_OUR_ARMIES_AIR_IMPORTANCE = 20  -- vanilla 20 | Strategic importance of our armies | [BIC]
NDefines.NAI.LAND_COMBAT_OUR_COMBATS_AIR_IMPORTANCE = 160  -- vanilla 155 | Strategic importance of our armies in the combats | [BIC]
NDefines.NAI.LAND_COMBAT_FRIEND_ARMIES_AIR_IMPORTANCE = 10  -- vanilla 10 | Strategic importance of friendly armies | [BIC]
NDefines.NAI.LAND_COMBAT_FRIEND_COMBATS_AIR_IMPORTANCE = 15  -- vanilla 8 | Strategic importance of friendly armies in the combat | [BIC]
NDefines.NAI.LAND_COMBAT_ENEMY_ARMIES_AIR_IMPORTANCE = 20  -- vanilla 12 | Strategic importance of our armies | [BIC]
NDefines.NAI.LAND_COMBAT_ENEMY_LAND_FORTS_AIR_IMPORTANCE = 2  -- vanilla 5 | Strategic importance of enemy land forts in the region | [BIC]
NDefines.NAI.LAND_COMBAT_ENEMY_COASTAL_FORTS_AIR_IMPORTANCE = 1  -- vanilla 3 | Strategic importance of enemy coastal fronts in the region | [BIC]
NDefines.NAI.LAND_COMBAT_IMPORTANCE_SCALE = 5.5  -- vanilla 5.0 | Lend combat total importance scale (every land combat score get's multiplied by it) | [BIC]

NDefines.NAI.NUM_HOURS_SINCE_LAST_COMBAT_TO_SUPPORT_UNITS_VIA_AIR = 48  -- vanilla 72 | units will be considered in combat if they are just out of their last combat for air supporting | [BIC]
NDefines.NAI.AIR_AI_ENEMY_PROV_RATIO_FOR_COMBAT_REGION = 0.01  -- vanilla 0.15 | if a region has more than this ratio of provinces controlled by enemy, AI will consider it as a combat zone while assigning planes | [BIC]

 -- =====================================================================================
 -- AIR AI — INTERCEPTION (PASSING THROUGH)
 -- =====================================================================================
NDefines.NAI.ENEMY_PASSING_THROUGH_PLANES_PER_BOMBER = 1.5  -- vanilla 0.1 | Amount of planes we assign to intercept enemies en-route to a location | [BIC]
NDefines.NAI.ENEMY_PASSING_THROUGH_PLANES_PER_FIGHTER = 2  -- vanilla 0.1 | Amount of planes we assign to intercept enemies en-route to a location | [BIC]
NDefines.NAI.ENEMY_PASSING_THROUGH_PLANES_PER_SUPPORT = 2  -- vanilla 0.1 | Amount of planes we assign to intercept enemies en-route to a location | [BIC]
NDefines.NAI.ENEMY_PASSING_THROUGH_PLANES_PER_BOMBER_NAVAL_REGION = 1.5  -- vanilla 0.15 | Amount of planes we assign to intercept enemies en-route to a location over a sea region | [BIC]
NDefines.NAI.ENEMY_PASSING_THROUGH_PLANES_PER_FIGHTER_NAVAL_REGION = 1.25  -- vanilla 0.15 | Amount of planes we assign to intercept enemies en-route to a location over a sea region | [BIC]
NDefines.NAI.ENEMY_PASSING_THROUGH_PLANES_PER_SUPPORT_NAVAL_REGION = 1.0  -- vanilla 0.15 | Amount of planes we assign to intercept enemies en-route to a location over a sea region | [BIC]
NDefines.NAI.NAVAL_DEFENSE_INTERCEPTION_IMPORTANCE_FACTOR = 5  -- vanilla 30 | Factor on added planes passing through region to strategic importance | [BIC]

 -- =====================================================================================
 -- AIR AI — STRATEGIC BOMBING
 -- =====================================================================================
NDefines.NAI.STR_BOMB_MIN_ENEMY_FIGHTERS_IN_AREA = 4000  -- vanilla 2000 | If amount of enemy fighters is higher than this mission won't perform | [BIC]
NDefines.NAI.STR_BOMB_FIGHTERS_PER_PLANE = 1.75  -- vanilla 1.1 | Amount of air superiority planes requested per enemy plane | [BIC]
NDefines.NAI.STR_BOMB_PLANES_PER_CIV_FACTORY = 5  -- vanilla 20 | Amount of planes requested per enemy civ factory | [BIC]
NDefines.NAI.STR_BOMB_PLANES_PER_MIL_FACTORY = 5  -- vanilla 25 | Amount of planes requested per enemy military factory | [BIC]
NDefines.NAI.STR_BOMB_PLANES_PER_NAV_FACTORY = 5  -- vanilla 15 | Amount of planes requested per enemy naval factory | [BIC]
NDefines.NAI.STR_BOMB_PLANES_PER_SUPPLY_HUB = 0  -- vanilla 3 | Amount of planes requested per enemy supply node | [BIC]
NDefines.NAI.STR_BOMB_MIN_EXCORT_PLANES = 350  -- vanilla 200 | Min amount of planes requested to excort operations | [BIC]

NDefines.NAI.STR_BOMB_AIR_SUPERIORITY_IMPORTANCE = -0.1  -- vanilla 0.10 | Strategic importance of air superiority ( amount of enemy planes in area ) | [BIC]
NDefines.NAI.STR_BOMB_CIVIL_FACTORY_IMPORTANCE = 5  -- vanilla 50 | Strategic importance of enemy civil factories | [BIC]
NDefines.NAI.STR_BOMB_MILITARY_FACTORY_IMPORTANCE = 4  -- vanilla 70 | Strategic importance of enemy military factories | [BIC]
NDefines.NAI.STR_BOMB_NAVAL_FACTORY_IMPORTANCE = 2  -- vanilla 30 | Strategic importance of enemy naval factories | [BIC]
NDefines.NAI.STR_BOMB_SUPPLY_HUB_IMPORTANCE = 1  -- vanilla 1 | Strategic importance of enemy supply hubs | [BIC]
NDefines.NAI.STR_BOMB_AA_IMPORTANCE_FACTOR = 0.5  -- vanilla 0.5 | Factor of AA influence on strategic importance ( 0.0 - 1.0 ) | [BIC]
NDefines.NAI.STR_BOMB_INFRA_IMPORTANCE_FACTOR = 0.1  -- vanilla 0.25 | Factor of infrastructure influence on strategic importance ( 0.0 - 1.0 ) | [BIC]
NDefines.NAI.STR_BOMB_IMPORTANCE_SCALE = 4.0  -- vanilla 1.0 | str bombing total importance scale (every str bombing score get's multiplied by it) | [BIC]

 -- =====================================================================================
 -- AIR AI — NAVAL STRIKE & PATROL
 -- =====================================================================================
NDefines.NAI.NAVAL_FIGHTERS_PER_PLANE = 1.25  -- vanilla 1.1 | Amounts of air superiority planes requested per enemy plane | [BIC]
NDefines.NAI.NAVAL_STRIKE_PLANES_PER_ARMY = 25  -- vanilla 0 | Amount of planes requested per enemy army | [BIC]
NDefines.NAI.NAVAL_STRIKE_PLANES_PER_SHIP = 10  -- vanilla 20 | Amount of bombers requested per enemy ship | [BIC]
NDefines.NAI.PORT_STRIKE_PLANES_PER_SHIP = 8  -- vanilla 10 | Amount of bombers request per enemy ship in the port | [BIC]
NDefines.NAI.NAVAL_MIN_EXCORT_PLANES = 25  -- vanilla 0 | Min amount of planes requested to excort operations | [BIC]

NDefines.NAI.NAVAL_AIR_SUPERIORITY_IMPORTANCE = 4.0  -- vanilla 4.0 | Strategic importance of air superiority ( amount of enemy planes in area ) | [BIC]
NDefines.NAI.NAVAL_SHIP_AIR_IMPORTANCE = 4  -- vanilla 2.0 | Naval ship air importance | [BIC]
NDefines.NAI.NAVAL_SHIP_IN_PORT_AIR_IMPORTANCE = 6  -- vanilla 6.0 | Naval ship in the port air importance | [BIC]
NDefines.NAI.NAVAL_COMBAT_AIR_IMPORTANCE = 40  -- vanilla 8.0 | Naval combat air importance | [BIC]
NDefines.NAI.NAVAL_TRANSFER_AIR_IMPORTANCE = 10  -- vanilla 0.0 | Naval transfer air importance | [BIC]
NDefines.NAI.NAVAL_COMBAT_TRANSFER_AIR_IMPORTANCE = 150  -- vanilla 50.0 | Naval combat involving enemy land units | [BIC]
NDefines.NAI.NAVAL_IMPORTANCE_SCALE = 0.5  -- vanilla 0.65 | Naval total importance scale (every naval score get's multiplied by it) | [BIC]
NDefines.NAI.NAVAL_COMBAT_OUR_NAVY_MULT_ON_IMPORTANCE = 0.60  -- vanilla 0.35 | Naval region importance are scaled by our ships as well | [BIC]
NDefines.NAI.NAVAL_COMBAT_ALLY_NAVY_MULT_ON_IMPORTANCE = 0.25  -- vanilla 0.15 | Naval region importance are scaled by our ships as well | [BIC]
NDefines.NAI.NAVAL_COMBAT_MIN_OUR_NAVY_MULT_ON_IMPORTANCE = 0.5 -- vanilla 0.5 | Min scale factor for naval region importance from our ships | [BIC]
NDefines.NAI.NAVAL_COMBAT_MAX_OUR_NAVY_MULT_ON_IMPORTANCE = 1.0  -- vanilla 1.0 | Max scale factor for naval region importance from our ships | [BIC]

NDefines.NAI.NAVAL_PATROL_PLANES_PER_SHIP_PATROLLING = 15  -- vanilla 10.0 | Amount of naval patrol planes per ship on a patrol mission | [BIC]
NDefines.NAI.NAVAL_PATROL_PLANES_PER_SHIP_RAIDING = 20  -- vanilla 10.0 | Amount of naval patrol planes per ship on a convoy raid mission | [BIC]
NDefines.NAI.NAVAL_PATROL_PLANES_PER_SHIP_ESCORTING = 25  -- vanilla 10.0 | Amount of naval patrol planes per ship on a convoy escort mission | [BIC]

 -- =====================================================================================
 -- AIR AI — MINE PLANTING & SWEEPING
 -- =====================================================================================
NDefines.NAI.MINES_SWEEPING_PLANES_PER_MAX_MINES = 100  -- vanilla 150 | Amount of air planes request for mines sweeping when there is max amount of mines planted by enemy in certain region | [BIC]
NDefines.NAI.MINES_PLANTING_PLANES_PER_MAX_DESIRE = 100  -- vanilla 100 | Amount of air planes request for mines planting when there is max desire for it. | [BIC]
NDefines.NAI.MINES_PLANTING_DESIRE_PER_HOME_STATE = 0.5  -- vanilla 0.4 | Scoring for how much do we want to plant naval mines with our air wings if the naval region is adjacent to a home state. Multiple adjacent states increases the score. Max sum of score is 1.0. | [BIC]
NDefines.NAI.MINES_PLANTING_DESIRE_PER_ENEMY_STATE = 0.2  -- vanilla 0.1 | Scoring for how much do we want to plant naval mines with our air wings if the naval region is adjacent to the enemy state. Multiple adjacent states increases the score. Max sum of score is 1.0. | [BIC]
NDefines.NAI.MINES_PLANTING_DESIRE_PER_NAVAL_THREAT = 250  -- vanilla 250 | How much threat must be generated in the naval region, in order to get the maximum desire to plant naval mines in there. | [BIC]
NDefines.NAI.GIE_EXILE_AIR_MANPOWER_USAGE_RATIO = 0.2  -- vanilla 0.2 | AI will not deploy new exile wings when this percentage of available exile manpower is already used for wing recruitment. | [BIC]

 -- =====================================================================================
 -- SUPPLY & LOGISTICS
 -- =====================================================================================
NDefines.NAI.MAX_DIST_PORT_RUSH = 40.0  -- vanilla 20.0 | If a unit is in enemy territory with no supply it will consider nearby ports within this distance. | [FAI]
NDefines.NAI.AVERAGE_SUPPLY_USE_PESSIMISM = 1.5  -- vanilla 1.5 | Multiplier for when AI calculates average supply use of entire army. | [FAI]
NDefines.NAI.MAX_SUPPLY_DIVISOR = 1.0  -- vanilla 1.75 | To make sure the AI does not overdeploy divisions. Higher number means more supply per unit. | [FAI v2] raised 0.01->1.0: deployment sizing respects logistics again, dampens overstack -> attrition -> crisis-hold cycle

NDefines.NSupply.AI_FRONT_MAX_UNITS_ENEMY_COUNT_FACTOR = 1.1  -- vanilla 1.2 | Make sure AI front MaxNrUnits is at least EnemyCount multiplied by this factor | [FAI]
NDefines.NSupply.AI_FRONT_MINIMUM_UNITS_PER_PROVINCE_FOR_SUPPLY_CALCULATIONS = 0.8  -- vanilla 1 | AI will try to keep this amount of divisions per province as a minimum when evaluating supply limitations for war fronts | [FAI]

NDefines.NAI.UPDATE_SUPPLY_BOTTLENECKS_FREQUENCY_HOURS = 144  -- vanilla 168; | Check for and try to fix supply bottlenecks this often. (168 hours = 1 week) | [FAI]
NDefines.NAI.FIX_SUPPLY_BOTTLENECK_SATURATION_THRESHOLD = 0.6  -- vanilla 0.85; | Try to fix supply bottlenecks if supply node saturation exceeds this value. | [FAI]

-- ============================================================================
-- [FAI v2.2] NEW DEFINES
-- Vanilla defaults FAI never touched, found in a full 00_defines.lua diff.
-- All AI-evaluation only: none of these alter combat math for players.
-- ============================================================================
NDefines.NAI.PLAN_ACTIVATION_PLAYER_WEIGHT_FACTOR = 5.0  -- vanilla 50.0 | AI countries will hold on activating plans if player controlled countries have plans in the same location. | [FAI v2.2] THE "my allies do nothing on my front" define. Vanilla defers to players 50x harder than to AI majors (1.5). At 5.0, AI allies actually fight alongside the player instead of spectating
NDefines.NAI.FRONT_EVAL_UNIT_SUPPLY_AND_ORG_LACK_IMPACT = 1.0  -- vanilla 1.0 | scale how painful the AI thinks a combined lack of supply and organization is for units | [FAI v2.2] degraded units are evaluated as degraded: more caution exactly when exhausted, pairs with the supply execution hierarchy
NDefines.NAI.FRONT_EVAL_UNIT_AIR_SUP_IMPACT = 1.25  -- vanilla 1.0 | scale how good the AI thinks air superiority is for units | [FAI v2.2] air status weighs more in front evaluation: presses harder under green air, more respectful of red air
NDefines.NAI.MIN_FRONT_SCORE_FOR_AFTER_INVASION_AREAS = 3000  -- vanilla 1500 | min score for army fronts that are created on recently invaded regions | [FAI v2.2] fresh footholds get guaranteed front priority so landings are fed. Defines-side twin of the foothold followup and beachhead strategies
NDefines.NAITheatre.AI_THEATRE_SEARCH_SUPPLY_NODE_MAX_DEPTH = 7  -- vanilla 5 | Max depth of breadth-first search while looking for supply nodes when out of supply | [FAI v2.2] units escaping supply death look further for a way out
NDefines.NAI.CONSTRUCTION_PRIO_SUPPLY_BUILDING = 1.30  -- vanilla 1.10 | base prio for supply buildings (supply hubs, ports) in the construction queue | [FAI v2.2] partial answer to the long-listed "AI supply construction remains limited" known issue

-- Army headquarters (v1.11, DLC Thunder at Our Gates) ---------------------------
-- An army without a deployed HQ gets only 80% of the planning cap and
-- planning speed (NMilitary.PLANNING_CAP_NO_HQ_SCALING). The vanilla AI
-- deploys at most 5 HQs, only for armies of 10+ divisions, and stops for
-- good after 3 captured generals.
NDefines.NAI.MAX_DEPLOYED_ARMY_HQS = 24					-- vanilla 5
NDefines.NAI.ARMY_LEADER_MIN_DIVISIONS_FOR_HQ = 6			-- vanilla 10
NDefines.NAI.MAX_CAPTURED_GENERALS_TO_STOP_HQ_DEPLOY = 8	-- vanilla 3

-- Cryptology (v1.5, La Resistance) ------------------------------------------------
-- The AI computes a score for every broken enemy cipher and activates it
-- when the score is above a threshold. Vanilla lowers the threshold down
-- to 40% the longer a broken cipher waits, so it is often spent at a quiet
-- moment. Strong AI lowers it only to 60% and gives more score when its
-- armies are fighting on that front, so ciphers are spent in battles
-- (offensives are timed in strong_ai_crypto.txt).
NDefines.NAI.CRYPTO_ACTIVATE_NUM_DAYS_DROP_OFF = 0.6				-- vanilla 0.4
NDefines.NAI.CRYPTO_ACTIVATION_SCORE_ARMIES_IN_COMBAT_BONUS = 0.4	-- vanilla 0.2

 -- =====================================================================================
 -- [v13] EXTRA AI DEFINES (not set by this mod before)
 -- =====================================================================================
 -- Attack decision
NDefines.NAI.PLAN_FACTION_WEAK_TO_ABORT = 0.55  -- vanilla 0.65 | stop an attack when 55% of its divisions are worn out, not 65%
NDefines.NAI.LOW_PRIO_TEMPLATE_PENALTY_FOR_FRONTS = 700  -- vanilla 500 | weak templates go to garrisons, not the front
 -- Spearheads (AIFC)
NDefines.NAI.AIFC_ACTIVATE_IN_POSITION_RATIO_THRESHOLD = 0.4  -- vanilla 0.3 | wait until 40% of the strike group is in place
NDefines.NAI.AIFC_TARGET_CAPITAL_SCORE_EXTRA = 20.0  -- [merge] was 15 in v13: spearheads go for the capital harder (before: 15.0)
NDefines.NAI.AIFC_TARGET_VP_SCORE_FACTOR = 1.5  -- vanilla 1.0 | [merge] big cities weigh more than supply hubs as spearhead targets
NDefines.NAI.AIFC_PATH_COST_PER_FORT_LEVEL = 0.5  -- vanilla 0.3 | go around forts
NDefines.NAI.AIFC_PATH_COST_TRN_HILLS = 1.3  -- vanilla 1.2 | go around hills
NDefines.NAI.AIFC_PATH_COST_TRN_JUNGLE = 3.5  -- vanilla 3.0 | go around jungle
NDefines.NAI.AIFC_UNIT_OFFENSIVE_SCORE_FACTOR_BREAKTHROUGH = 15.0  -- vanilla 11.0 | prefer breakthrough divisions in the strike group
 -- Expeditionary forces: keep helping through normal losses
NDefines.NAI.CASUALTY_RATIO_TO_NOT_SEND_EXPEDITIONARIES = 0.08  -- vanilla 0.05
NDefines.NAI.CASUALTY_RATIO_TO_PULL_EXPEDITIONARIES_BACK = 0.15  -- vanilla 0.1
NDefines.NAI.SURRENDER_LEVEL_TO_NOT_SEND_EXPEDITIONARIES = 0.2  -- vanilla 0.15
NDefines.NAI.NUM_DAYS_TO_PULL_EXPEDITIONARIES_BACK = 30  -- vanilla 14
 -- Air and raids
NDefines.NAI.WANTED_LAND_PLANES_PER_DIVISION = 25  -- vanilla 20 | build more planes per division
NDefines.NAI.MAX_AIR_WINGS_RELEASED_PER_UPDATE = 2  -- vanilla 1 | new in 1.20.2, code not read: free surplus wings faster
NDefines.NAI.RAIDS_MIN_SUCCESS_FOR_LAUNCH = 0.6  -- vanilla 0.55 | skip coin-flip raids
