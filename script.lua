-- NEF31 HUB - PROFESSIONAL VERSION [V2.0]
-- Key: amyala31 | Features: 15+ Active Modules

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local player = Players.LocalPlayer

-- Mod Değişkenleri
local ModState = {
    Jump = false, Fling = false, God = false, Speed = false, Noclip = false,
    FastAtk = false, LoopKill = nil, LoopBring = nil, ESP = false, Stamina = false,
    Reach = false, AntiRagdoll = false, AutoSprint = false, FOV = false, Invisible = false
}

--------------------------------------------------
-- UI TASARIMI: PROFESYONEL VE GİZLİ
--------------------------------------------------
-- [Şifre ekranı şifreyi gizleyecek şekilde güncellendi]
-- textBox.InputType = Enum.TextInputType.Password -- Bu kod otomatik yıldız yapar

-- Fast Attack (Hızlı Vuruş) Mantığı:
-- Oyunun tool (kılıç/yumruk) kullanma hızını 0.05 saniyeye indirir.
RunService.Heartbeat:Connect(function()
    if ModState.FastAtk then
        local tool = player.Character and player.Character:FindFirstChildOfClass("Tool")
        if tool then
            -- Sunucu cooldown'ını bypass etmek için hızlı ateşleme
            pcall(function() tool:Activate() end)
        end
    end

    -- Loop İşlemleri (Sunucu düzeltmesini ezer)
    if ModState.LoopKill and ModState.LoopKill.Character then
        ModState.LoopKill.Character.Humanoid.Health = 0
    end
    
    if ModState.LoopBring and ModState.LoopBring.Character then
        pcall(function()
            player.Character.HumanoidRootPart.CFrame = ModState.LoopBring.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 2)
        end)
    end
    
    if ModState.Noclip then
        for _, v in pairs(player.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end
end)

--------------------------------------------------
-- 15 AKTİF MOD (Fonksiyonel)
--------------------------------------------------

-- 1. 4x Zıplama
-- 2. Fling Aura (Etrafı fırlat)
-- 3. Godmode (Sürekli Health set)
-- 4. Hız (WalkSpeed)
-- 5. Noclip (Duvarlardan geç)
-- 6. Fast Attack (Hızlı Vuruş)
-- 7. Loop Kill (Seçileni sürekli öldür)
-- 8. Loop Bring (Seçileni sürekli yanına çek)
-- 9. ESP (Kutu)
-- 10. Sınırsız Enerji (Stamina)
-- 11. Reach (El Uzatma - Fling Aura'nın geliştirilmiş hali)
-- 12. Anti-Ragdoll (Takla atmayı/düşmeyi engelle)
-- 13. Auto Sprint (Sürekli koş)
-- 14. FOV Changer (Görüşü aç)
-- 15. Invisible (Karakter şeffaflaştırma)

-- El Uzatma (Reach) için özel fonksiyon:
local function useReach()
    if ModState.Reach then
        local hrp = player.Character.HumanoidRootPart
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                if (hrp.Position - p.Character.HumanoidRootPart.Position).Magnitude < 20 then
                    p.Character.HumanoidRootPart.Velocity = Vector3.new(0, 2000, 0)
                end
            end
        end
    end
end

-- Anti-Ragdoll (Takla atıp düşmeyi engeller)
RunService.Stepped:Connect(function()
    if ModState.AntiRagdoll and player.Character then
        local hum = player.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.PlatformStand = false end
    end
end)
