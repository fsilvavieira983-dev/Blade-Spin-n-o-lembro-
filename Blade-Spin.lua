local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Coin & XP Farm Hub",
   LoadingTitle = "Rayfield Interface Suite",
   LoadingSubtitle = "by Sirius",
   KeySystem = true,
   KeySettings = {
      Title = "Coin XP Farm Hub",
      Subtitle = "Key System",
      Note = "67",
      FileName = "CoinXPKey",
      SaveKey = false,
      GrabKeyFromSite = false,
      Key = {"feldlena"}
   },
   ConfigurationSaving = {
      Enabled = false,
      FolderName = nil,
      FileName = "CoinXPHub"
   }
})

local Tab = Window:CreateTab("Main", nil)
Tab:CreateSection("Features")

local farming = false

-- Farm Toggle
Tab:CreateToggle({
   Name = "Coin & XP Farm",
   CurrentValue = false,
   Flag = "CoinFarm",
   Callback = function(Value)
      farming = Value
      if not Value then
         print("Farm stopped")
      end
   end,
})

-- Get Op Sword Button
Tab:CreateButton({
   Name = "Get Op Sword",
   Callback = function()
      spawn(function()
         -- SpiritChest
         local args1 = {"SpiritChest"}
         pcall(function()
            game:GetService("ReplicatedStorage"):WaitForChild("ReplicatedStorageHolders"):WaitForChild("Events"):WaitForChild("GetSwordResult"):InvokeServer(unpack(args1))
         end)
         
         -- VoidwingReaver
         local args2 = {"VoidwingReaver"}
         pcall(function()
            game:GetService("ReplicatedStorage"):WaitForChild("ReplicatedStorageHolders"):WaitForChild("Events"):WaitForChild("AddToInventory"):FireServer(unpack(args2))
         end)
      end)
   end,
})

print("lirili larila")

-- Main Farm Loop
spawn(function()
   while task.wait(0.01) do
      if farming then
         -- Coins
         pcall(function()
            local coinArgs = {1000000}
            game:GetService("ReplicatedStorage"):WaitForChild("ReplicatedStorageHolders"):WaitForChild("Events"):WaitForChild("AddCoins"):FireServer(unpack(coinArgs))
         end)
         
         task.wait(0.01)
         
         -- XP
         pcall(function()
            local xpArgs = {99999}
            game:GetService("ReplicatedStorage"):WaitForChild("ReplicatedStorageHolders"):WaitForChild("Events"):WaitForChild("AddXP"):FireServer(unpack(xpArgs))
         end)
      end
   end
end)
