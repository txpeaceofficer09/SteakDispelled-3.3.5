local f = CreateFrame("Frame")

local function OnEvent(self, event, ...)
	local timestamp, event, srcGUID, srcName, srcFlags, dstGUID, dstName, dstFlags, spellID, spellName, spellSchool, stolenSpellID, stolenSpellName, stolenSpellSchool, stolenSpellType = ...

	if srcGUID == UnitGUID("player") then
		if subEvent == "SPELL_DISPEL" or subEvent == "SPELL_STOLEN" then
			print(("{star} %s removed from %s {star}"):format(stolenSpellName, dstName))
		end
	end
end

f:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED")

f:SetScript("OnEvent", OnEvent)

