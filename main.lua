-- DCTUpsLarge is a subclass of DCTUps, so a plain data tweak targeting
-- "all:DCTUps" also catches DCTUpsLarge instances and can clobber the
-- large-specific value depending on reapply order. Check the large class
-- first to avoid that.
local function apply_all()
  if not DCT.has_authority() then return end
  local DCTUpsLarge = DCT.object("/Script/AITycoon.DCTUpsLarge")
  for _, o in ipairs(DCT.find_all("DCTUps")) do
    pcall(function()
      if o:IsA(DCTUpsLarge) then
        o.CapacityKW = 400
      else
        o.CapacityKW = 40
      end
    end)
  end

  -- Substation is deliberately left alone: PowerStripPlus already manages
  -- its CapacityKW, and fighting it here would just make it flicker.
  for _, o in ipairs(DCT.find_all("DCTMiniReactor")) do
    pcall(function() o.CapacityKW = 1600 end)
  end

  -- Coolant Distribution Unit: CapacityKW drives both its 35kW heat rating
  -- and its displayed L/min flow rate (flow is derived from it, not a
  -- separate field), so one set covers both x5.
  for _, o in ipairs(DCT.find_all("DCTCoolantDistributionUnit")) do
    pcall(function() o.CapacityKW = 175 end)
  end
end

DCT.on("game_ready", apply_all)
DCT.on("data_reloaded", apply_all)
DCT.every(2000, apply_all)
