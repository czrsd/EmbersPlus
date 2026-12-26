---@meta

---@class UBP_EmbersCache_C : USaveGame
---@field ['MIDI Input'] FString
---@field ['MIDI Output'] FString
---@field FirstPlay boolean
---@field ['Vision Cache'] TMap<FString, FString>
---@field PathCache TMap<FString, FString>
---@field StyleCache TMap<int32, FString>
---@field OpenedStyleSets TSet<FString>
---@field Soundfont FString
---@field DownwardNotesInLivePlay boolean
---@field bMIDILoadPreventOverlap boolean
local UBP_EmbersCache_C = {}

function UBP_EmbersCache_C:Save() end


