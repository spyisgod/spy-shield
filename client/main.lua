local lastHealth = 200

-- Godmode Check
if Config.AntiGodmode.enabled then
    CreateThread(function()
        while true do
            Wait(Config.AntiGodmode.checkInterval)
            local ped = PlayerPedId()
            local health = GetEntityHealth(ped)
            
            if health > Config.AntiGodmode.maxHealth then
                -- Potential Godmode or health mod
                SetEntityHealth(ped, Config.AntiGodmode.maxHealth)
                if Config.Debug then print('Godmode detected (Health: '..health..')') end
            end
            
            -- If health hasn't changed despite being shot (simulated check)
            -- More advanced checks can be added here
        end
    end)
end

-- Weapon Realism (No-Recoil Prevention)
if Config.Realism.enabled then
    CreateThread(function()
        while true do
            local wait = 500
            local ped = PlayerPedId()
            
            if IsPedArmed(ped, 4) then
                wait = 0
                if IsPedShooting(ped) then
                    local _, weapon = GetCurrentPedWeapon(ped, true)
                    local isExcluded = false
                    for _, excluded in pairs(Config.Realism.excludedWeapons) do
                        if weapon == excluded then isExcluded = true break end
                    end
                    
                    if not isExcluded then
                        -- Apply Recoil Shake
                        ShakeGameplayCam('SMALL_EXPLOSION_SHAKE', Config.Realism.recoilStrength)
                        
                        -- Apply Manual Pitch/Yaw offset to combat No-Recoil scripts
                        local pitch = GetGameplayCamRelativePitch()
                        local heading = GetGameplayCamRelativeHeading()
                        
                        local recoilPitch = math.random() * Config.Realism.verticalRecoilMultiplier
                        local recoilHeading = (math.random() - 0.5) * Config.Realism.horizontalRecoilMultiplier
                        
                        SetGameplayCamRelativePitch(pitch + recoilPitch, 1.0)
                        SetGameplayCamRelativeHeading(heading + recoilHeading)
                    end
                end
            end
            Wait(wait)
        end
    end)
end
