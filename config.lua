Config = {}

Config.Debug = false

-- Godmode Prevention
Config.AntiGodmode = {
    enabled = true,
    checkInterval = 5000, -- 5 seconds
    maxHealth = 200,
}

-- Gunplay Realism (No-Recoil Prevention)
Config.Realism = {
    enabled = true,
    recoilStrength = 0.5, -- Extra shake strength
    verticalRecoilMultiplier = 1.2,
    horizontalRecoilMultiplier = 0.8,
    -- Weapons to exclude from realism (e.g. TASER)
    excludedWeapons = {
        `WEAPON_STUN枪`,
        `WEAPON_PETROLCAN`
    }
}
