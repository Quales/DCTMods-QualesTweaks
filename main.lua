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

  for _, o in ipairs(DCT.find_all("DCTMiniReactor")) do
    pcall(function() o.CapacityKW = 1600 end)
  end

  -- Coolant Distribution Unit: CapacityKW drives both its 35kW heat rating
  -- and its displayed L/min flow rate (flow is derived from it, not a
  -- separate field), so one set covers both x5.
  for _, o in ipairs(DCT.find_all("DCTCoolantDistributionUnit")) do
    pcall(function() o.CapacityKW = 175 end)
  end

  -- Max hall stage's water mains flow: 600 -> 2000 L/min. This lives on the
  -- UDCTProgressionCatalog data asset (not a settings class a plain tweak
  -- can target), but DCTWaterMain.Budget.BudgetLPerMin reads it live, so
  -- editing it here takes effect immediately, no restart needed.
  for _, o in ipairs(DCT.find_all("DCTProgressionCatalog")) do
    pcall(function()
      local stages = o.HallStages
      if stages[4] then stages[4].MainsFlowLPerMin = 2000 end
    end)
  end

  -- Max active projects: 16 -> 64. Plain reflected int32 on the project
  -- manager component itself (not a settings class), writable directly.
  for _, o in ipairs(DCT.find_all("DCTProjectManagerComponent")) do
    pcall(function() o.MaxActiveProjects = 64 end)
  end

  -- Max live products: 16 -> 256. Real formula (confirmed live) is
  -- min(ProductSlotsBase + ProductSlotsPerLevel * (Level - 1), MaxProductSlots),
  -- found on the UDCTProjectCatalog data asset referenced by each project
  -- manager's .Catalog. Setting Base = Max = 256 gives a flat 256 at every
  -- level (the add term is always >= 0, so the min always lands on 256),
  -- instead of only mattering once per-level growth would exceed it.
  for _, o in ipairs(DCT.find_all("DCTProjectManagerComponent")) do
    pcall(function()
      local cat = o.Catalog
      cat.ProductSlotsBase = 256
      cat.MaxProductSlots = 256
    end)
  end
end

DCT.on("game_ready", apply_all)
DCT.on("data_reloaded", apply_all)
DCT.every(2000, apply_all)
