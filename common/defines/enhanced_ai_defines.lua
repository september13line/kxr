----------------------------------------------------------------------------------------------------
-- ENHANCED AI
----------------------------------------------------------------------------------------------------
--------------------------------------------------
-- DESIGNS
--------------------------------------------------
NDefines.NAI.DEFAULT_MODULE_VARIANT_CREATION_XP_CUTOFF_LAND = 20 --50	-- Army XP needed before attempting to create a variant of a type that uses the tank designer (the tank designer DLC feature must be active).
NDefines.NAI.DEFAULT_MODULE_VARIANT_CREATION_XP_CUTOFF_NAVY = 20 --50	-- Same as above but for the ship designer.
NDefines.NAI.DEFAULT_MODULE_VARIANT_CREATION_XP_CUTOFF_AIR = 20 --25	-- Same as above but for the air designer.

NDefines.NAI.VARIANT_CREATION_XP_RESERVE_LAND = 30 --50					-- If the AI lacks army XP to create a variant it will reserve this much XP for variant creation so that it will eventually be able to create a variant.
NDefines.NAI.VARIANT_CREATION_XP_RESERVE_NAVY = 30 --50					-- Same as above but for navy XP.
NDefines.NAI.VARIANT_CREATION_XP_RESERVE_AIR  = 30 --50					-- Same as above but for air XP.

-- The AI uses the below values when selecting which design to make among the types that use the tank designer
-- (the tank designer DLC feature must be active). For each role, the highest priority AI design that can be
-- created, if any, is assigned a weight. Any design with a weight of zero or a weight that falls below the
-- cutoff is dropped. A random design is then picked from the remaining.
-- Weight is calculated as AlternativeFactor * DemandFactor.
-- An "alternative" is a producible design of the same archetype (each specialized type is its own archetype).

NDefines.NAI.LAND_DESIGN_ALTERNATIVE_ABSENT = 1000000
NDefines.NAI.LAND_DESIGN_ALTERNATIVE_OF_LESSER_TECH = 10000
NDefines.NAI.LAND_DESIGN_ALTERNATIVE_OF_EQUAL_TECH = 100
NDefines.NAI.LAND_DESIGN_ALTERNATIVE_OF_GREATER_TECH = 1

-- If a template may be reinforced with the archetype it's considered to be "demanded". If multiple conditions
-- are met, e.g. it's both in the field and in training, the largest value is used.

NDefines.NAI.LAND_DESIGN_DEMAND_FIELD_DIVISION = 20
NDefines.NAI.LAND_DESIGN_DEMAND_TRAINING_DIVISION = 15
NDefines.NAI.LAND_DESIGN_DEMAND_GARRISON_DIVISION = 10
NDefines.NAI.LAND_DESIGN_DEMAND_UNUSED_TEMPLATE = 1
NDefines.NAI.LAND_DESIGN_DEMAND_ABSENT = 1

-- If a design with a weight when divided by the largest weight falls below this value it's excluded from the
-- selection. Valid values are in the range [0, 1] inclusive.

NDefines.NAI.LAND_DESIGN_CUTOFF_AS_PERCENTAGE_OF_MAX = 0.25 --0.25

NDefines.NMilitary.AI_BATTALION_BUILD_ORDER = {
	1, 4, 7, 10, 13,
	2, 5, 8, 11, 14,
	3, 6, 9, 12, 15,
	16, 18, 20, 22, 24,
	17, 19, 21, 23, 25
}

--------------------------------------------------
-- XP SPENDING DESIRES
--------------------------------------------------
-- The AI "desires" to spend XP on doctrines, templates, and equipment.
-- The desire is built up over time and when XP is available it spends it on the action that has the highest accumulated desire. After spending XP the desire is reset, in effect balancing the desires.
-- Below is the daily desire gain for each action.

NDefines.NAI.DESIRE_USE_XP_TO_UNLOCK_LAND_DOCTRINE = 1.0    -- How quickly is desire to unlock land doctrines accumulated?
NDefines.NAI.DESIRE_USE_XP_TO_UNLOCK_NAVAL_DOCTRINE = 1.0   -- How quickly is desire to unlock naval doctrines accumulated?
NDefines.NAI.DESIRE_USE_XP_TO_UNLOCK_AIR_DOCTRINE = 1.0     -- How quickly is desire to unlock air doctrines accumulated?

NDefines.NAI.DESIRE_USE_XP_TO_UPDATE_LAND_TEMPLATE = 5.0    -- How quickly is desire to update/create templates accumulated?
NDefines.NAI.DESIRE_USE_XP_TO_UPGRADE_LAND_EQUIPMENT = 2.0  -- How quickly is desire to update/create land equipment variants accumulated?
NDefines.NAI.DESIRE_USE_XP_TO_UPGRADE_NAVAL_EQUIPMENT = 2.0 -- How quickly is desire to update/create naval equipment variants accumulated?
NDefines.NAI.DESIRE_USE_XP_TO_UPGRADE_AIR_EQUIPMENT = 2.0   -- How quickly is desire to update/create air equipment variants accumulated?

NDefines.NAI.DESIRE_USE_XP_TO_UNLOCK_ARMY_SPIRIT = 0.20      -- How quickly is desire to unlock army spirits accumulated?
NDefines.NAI.DESIRE_USE_XP_TO_UNLOCK_NAVY_SPIRIT = 0.20      -- How quickly is desire to unlock naval spirits accumulated?
NDefines.NAI.DESIRE_USE_XP_TO_UNLOCK_AIR_SPIRIT = 0.20       -- How quickly is desire to unlock air spirits accumulated?

--------------------------------------------------
-- WANTED NUMBER OF DIVISIONS
--------------------------------------------------
	-- Calculating wanted nr of divisions
NDefines.NAI.WANTED_UNITS_INDUSTRY_FACTOR = 1.60                        -- How many units a country wants is partially based on how much military industry that is available
NDefines.NAI.WANTED_UNITS_THREAT_BASE = 0.7                             -- If no threat, multiply min wanted units by this
NDefines.NAI.WANTED_UNITS_THREAT_MAX = 6.0                             -- Normalized threat is clamped to this
NDefines.NAI.WANTED_UNITS_WAR_THREAT_FACTOR = 1.15                       -- Factor threat with this if country is at war. this value is overriden by the value in ideology database if that value exceedes this.
NDefines.NAI.WANTED_UNITS_DANGEROUS_NEIGHBOR_FACTOR = 1.15              -- Factor if has dangerous neighbor
NDefines.NAI.WANTED_UNITS_MANPOWER_DIVISOR = 21000                      -- Normalizing divisor for AI manpower. (for each x max available manpower, they want one division)
NDefines.NAI.WANTED_UNITS_WEIGHT_FRONTS_WANT = 0.35                      -- Weight of front needs when computing final nr wanted units
NDefines.NAI.WANTED_UNITS_WEIGHT_FACTORIES = 0.45                        -- Weight of military factories when computing final nr wanted units
NDefines.NAI.WANTED_UNITS_WEIGHT_MANPOWER = 0.3                         -- Weight of manpower availability when computing final nr wanted units
NDefines.NAI.WANTED_UNITS_MIN_DEFENCE_FACTOR = 0.4						-- Factor on units required for min defence
	-- End of calculating wanted nr of divisions

NDefines.NAI.WANTED_UNITS_MAX_WANTED_CAP = 1000	-- Maximum wanted divisions for a country. This can be exceeded by certain hardcoded multipliers, but not by base calculation logic.

--------------------------------------------------
-- DIVISION UPGRADES, DEPLOYMENT & TRAINING
--------------------------------------------------
NDefines.NAI.STOP_TRAINING_FULLY_TRAINED_FACTOR = 0.99  -- vanilla 0.95 | ai will not train if at least this ratio of divisions in the army are fully trained
NDefines.NAI.UPGRADE_DIVISION_RELUCTANCE = 3  -- vanilla 7 | How often to consider upgrading to new templates for units in the field
NDefines.NAI.UPGRADE_PERCENTAGE_OF_FORCES = 0.08  -- vanilla 0.20 | How big part of the army that should be considered for upgrading
NDefines.NAI.UPGRADES_DEFICIT_LIMIT_DAYS = 120  -- vanilla 60 | Ai will avoid upgrading units in the field to new templates if it takes longer than this to fullfill their equipment need

NDefines.NAI.START_TRAINING_EQUIPMENT_LEVEL = 0.25  -- vanilla 0.40 | ai will not start to train if equipment drops below this level
NDefines.NAI.STOP_TRAINING_EQUIPMENT_LEVEL = 0.10  -- vanilla 0.25 | ai will not train if equipment drops below this level
NDefines.NAI.START_TRAINING_SUPPLY_LEVEL = 0.25  -- vanilla 0.40 | ai will not start to train if supply ratio drops below this level
NDefines.NAI.STOP_TRAINING_SUPPLY_LEVEL = 0.15  -- vanilla 0.30 | ai will not train if supply ratio drops below this level

--------------------------------------------------
-- EQUIPMENT PRODUCTION
--------------------------------------------------
NDefines.NAI.PRODUCTION_EQUIPMENT_SURPLUS_FACTOR = 0.4 -- vanilla 0.8 | Base value for how much of currently used equipment the AI will at least strive to have in stock
NDefines.NAI.PRODUCTION_EQUIPMENT_SURPLUS_FACTOR_GARRISON = 0.1 -- vanilla 0.3 | Base value for how much of currently used equipment the AI will at least strive to have in stock for garrison forces

--------------------------------------------------
-- NAVY & AIR FORCE TRAINING
--------------------------------------------------
NDefines.NAI.MAX_FULLY_TRAINED_SHIP_RATIO_FOR_TRAINING = 0.95  -- vanilla 0.7 | ai will not train a taskforce if fully trained ships are above this ratio | [VNR]
NDefines.NNavy.AI_MAX_TASKFORCES_PER_TRAINING_OBJECTIVE = 20  -- vanilla 5 | Max number of taskforces we desire for AI to put in each fleet that is training. | [VNR]
NDefines.NAI.MAX_FUEL_CONSUMPTION_RATIO_FOR_AIR_TRAINING = 0.90  -- vanilla 0.20 | ai will use at most this ratio of affordable fuel for air training
NDefines.NAI.MAX_FUEL_CONSUMPTION_RATIO_FOR_NAVY_TRAINING = 0.60  -- vanilla 0.20 | ai will use at most this ratio of affordable fuel for naval training

--------------------------------------------------
-- RAILWAY GUNS
--------------------------------------------------
NDefines.NAI.RAILWAY_GUN_PRODUCTION_BASE_DIVISIONS_RATIO_PERCENT = 5  -- vanilla 0 | Base ratio of desired railway guns to divisions for AI (5 means 5%). Can be modified by railway_guns_divisions_ratio AI strategy value
NDefines.NAI.RAILWAY_GUN_PRODUCTION_MIN_DIVISONS = 50  -- vanilla 20 | Minimum required number of divisions for the AI to consider producing railway guns
NDefines.NAI.RAILWAY_GUN_PRODUCTION_MIN_FACTORIES = 25  -- vanilla 10 | Minimum required number of military factories for the AI to consider producing railway guns

--------------------------------------------------
-- INTELLIGENCE AGENCY
--------------------------------------------------
NDefines.NOperatives.AGENCY_AI_BASE_NUM_FACTORIES = 15.0  -- vanilla 25.0 | Used by AI to pace the upgrades. Formula : if( AGENCY_AI_BASE_NUM_FACTORIES <= num_civ_factories - num_upgrades * AGENCY_AI_PER_UPGRADE_FACTORIES ) | [FAI]
NDefines.NOperatives.AGENCY_AI_PER_UPGRADE_FACTORIES = 4.0  -- vanilla 6.0 | Used by AI to pace the upgrades. Formula : if( AGENCY_AI_BASE_NUM_FACTORIES <= num_civ_factories - num_upgrades * AGENCY_AI_PER_UPGRADE_FACTORIES ) | [FAI]

--------------------------------------------------
-- ARMS MARKET
--------------------------------------------------
NDefines.NAI.EQUIPMENT_MARKET_MAX_CIVS_FOR_PURCHASES_RATIO = 0.2  -- vanilla 0.1 | Ratio of available civilian factories to max use for equipment purchases (0.2 = 20 %, so 50 available civs would mean max ca 10 civs to spend on purchases at any one time). Gets modified by equipment_market_spend_factories AI strategy.
NDefines.NAI.EQUIPMENT_MARKET_NR_DELIVERIES_SOFT_MAX = 7  -- vanilla 10 | AI tries to adjust assigned factories and amount of equipment to keep nr deliveries at max this

--------------------------------------------------
-- NAVAL INVASIONS
--------------------------------------------------
NDefines.NAI.MAX_INVASION_SIZE = 64  -- vanilla 24 | max invasion group size | [FAI/BIC]
NDefines.NAI.MIN_INVASION_AREA_SIZE_FOR_FLOATING_HARBORS = 1  -- vanilla 15 | AI will consider using floating harbors for naval invasion if invasion area is larger than this many provinces | [FAI/BIC]
NDefines.NAI.MAX_DISTANCE_NAVAL_INVASION = 400.0  -- vanilla 200.0 | AI is extremely unwilling to plan naval invasions above this naval distance limit. | [FAI v2] 100->150: stalemate breaker needs 'go around it' to include islands; still below vanilla to block suicide long-range landings

NDefines.NAI.INVASION_TARGET_DISTANCE_DENOMINATOR = 1000  -- vanilla 1000 | When selecting invasion target, divide this with (pixel) distance to get distance score factor. (Doesn't really affect the relative scoring, but it affects the linearity of the score function.)
NDefines.NAI.INVASION_TARGET_NO_PORT_FACTOR = 0.1  -- vanilla 0.3 | When selecting invasion target, multiply score with this if the target has no port | [FAI/BIC]
NDefines.NAI.INVASION_TARGET_TRUNCATION_SELECT_THRESHOLD = 0.9  -- vanilla 0.6 | When selecting invasion target, use this threshold for truncation selection. (1.0 means select highest scored target, 0.0 means select randomly from all possible target, 0.5 means select randomly from all targets with more than 50 % of highest score) | [FAI/BIC]
NDefines.NAI.INVASION_TARGET_PRIO_NOT_ENEMY_FACTOR = 0.15  -- vanilla 0.17 | When calculating priority for an invasion, factor the score with this if the target is not an actual enemy. | [FAI/BIC]

NDefines.NAI.ENEMY_HOME_AREA_RATIO_TO_DISABLE_INVASIONS = 0.3  -- vanilla 0.3 | if we are fighting against an enemy home area from our home area and if the enemy area is larger than this ratio, non strategy invasions are disabled | [BIC]
NDefines.NAI.ENEMY_NAVY_STRENGTH_DONT_BOTHER = 1.9  -- vanilla 2.5 | If the enemy has a navy at least these many times stronger that the own, don't bother invading | [BIC]
NDefines.NAI.RELATIVE_STRENGTH_TO_INVADE = 0.09  -- vanilla 0.08 | Compares the estimated strength of the country/faction compared to it's enemies to see if it should invade or stay at home to defend. | [BIC]
NDefines.NAI.RELATIVE_STRENGTH_TO_INVADE_DEFENSIVE = 0.1  -- vanilla 0.4 | Compares the estimated strength of the country/faction compared to it's enemies to see if it should invade or stay at home to defend, but while being a defensive country. | [BIC]

NDefines.NAI.INVASION_UNITS_READY_AT_MIN_PLAN = 0.90               -- Required readiness ratio when plan value is minimal (vanilla: 0.75)
NDefines.NAI.INVASION_UNITS_READY_AT_MAX_PLAN = 0.40               -- Required readiness ratio when plan value is maximal (vanilla: 0.25)

NDefines.NAI.MAX_UNIT_RATIO_FOR_INVASIONS = 0.3  -- vanilla 0.4 | countries won't use armies more than this ratio of total units for invasions | [BIC]
NDefines.NAI.MIN_UNIT_RATIO_FOR_INVASIONS = 0.1  -- vanilla 0.1 | don't allocate more divisions than this for naval invasions | [BIC]
NDefines.NAI.MIN_INVASION_PLAN_VALUE_TO_EXECUTE = 0.5  -- vanilla 0.3 | ai will only activate invasions if plan value is above this | [BIC] | [v12] was 0.75
NDefines.NAI.MIN_INVASION_ORG_FACTOR_TO_EXECUTE = 0.5  -- vanilla 0.9 | ai will only activate invasions if average org factor is above this | [BIC] | [v12] was 0.85: invasions rarely launched
NDefines.NAI.MIN_INVASION_UNITS_READY_TO_EXECUTE = 0.4  -- vanilla 0.9 | ai will only activate invasions if this ratio of assigned units are ready | [BIC] | [v12] was 0.8

NDefines.NAI.INVASION_COASTAL_PROVS_PER_ORDER = 60  -- vanilla 24 | AI will consider one extra invasion per number of provinces stated here (num orders = total coast / this) | [BIC]
NDefines.NAI.NAVAL_INVADED_AREA_PRIO_DURATION = 90  -- vanilla 90 | after successful invasion, AI will prio the enemy area for this number of days | [BIC]
NDefines.NAI.NAVAL_INVADED_AREA_PRIO_MULT = 2.0  -- vanilla 1.2 | fronts that belongs to recent invasions gets more prio | [BIC]
NDefines.NAI.MIN_NUM_CONQUERED_PROVINCES_TO_DEPRIO_NAVAL_INVADED_FRONTS = 30  -- vanilla 20 | if you conquer this amount of provinces after a naval invasion, it will lose its prio status and will act as a regular front | [BIC]

NDefines.NAI.FAILED_INVASION_AVOID_DURATION = 180  -- vanilla 60 | after a failed invasion, AI will down-prioritize invading the same area again for this number of days | [BIC]
NDefines.NAI.FAILED_INVASION_AREA_PRIO_FACTOR = 0.05  -- vanilla 0.5 | for every failed invasion on an area, factor that area's invasion prio with this value | [BIC]
NDefines.NAI.FAILED_INVASION_PORT_PRIO_FACTOR = 0.05  -- vanilla 0.66 | for every failed invasion on a target port (province), factor the chance that we try to invade that same port again (relative to other ports) | [BIC]

NDefines.NAI.CURRENT_LAW_SCORE_BONUS = 30.0  -- vanilla 50.0 | current score will get an additional bonus to its ai weight | [FAI/BIC]
