I am building a personal Arma 3 mini-mod (EP_LIB) that overrides CfgFactionClasses displayName entries (via config.cpp + #include "factions.hpp") across my modset (Vanilla, DLCs, Western Sahara, Expeditionary Forces, Aegis, Atlas, AddGis, Athena, Opfor Expanded, Revolución, Korsac, Ukrainian Armed Forces, QAV, and Global Ops Terrains).
When adding or editing factions in factions.hpp, strictly follow my naming convention:
1. Alliance / Alignment Prefixes (at the start of displayName):
	• [NATO] — Official NATO treaty members in 2035 lore (e.g., US Army, US Marine Corps, US Navy, British Army, CTRG Special Forces, German Army, French Army, Greek Army, Livonian Army, Horizon Islands Army).
	• [CSAT] — Official CSAT members in 2035 lore (e.g., Iranian Army, Chinese Army, CSAT Viper, Belarusian Army, Venezuelan Army, Argana Army, Turkish Army).
	• [IND] — All factions not formally part of [NATO] or [CSAT], regardless of editor side color (e.g., Australian Army, Israeli Army, Ukrainian Army, Serbian Army, Russian Army, Takistani Army, Sahrani Army, Chernarussian Army, Altis Army, PMCs, insurgents, separatists, UN observers, and police).
	• No prefix — Civilians and humanitarian organizations (Civilians (...), International Development & Aid Project).
2. Standardized Naming Rules:
	• Replace terms like Armed Forces, Defence Forces, or Military Force with Army (e.g., German Army, British Army, Livonian Army, Russian Army, Chinese Army, Iranian Army, Australian Army).
	• Rename Freedom and Independence Army (FIA) to Altis Partisans.
	• Rename Mediterranean variants to Arid.
3. Variant & Side Brackets (at the end of displayName):
	• Any faction with multiple regional/camo variants must explicitly state its variant in parentheses, including base variants (e.g., (Woodland), (Arid), (Desert), (Pacific), (Arctic)).
	• Never add (BLUFOR) in brackets.
	• Never add (OPFOR) at the end; OPFOR-aligned non-CSAT factions already use [IND] at the beginning, and only include (OPFOR) or (Independent) in brackets when disambiguating duplicate multi-side factions (e.g., [IND] Altis Partisans (OPFOR) vs [IND] Altis Partisans (Independent)).