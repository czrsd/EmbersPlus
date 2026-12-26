---@meta

---@class ULyricTinySoundFontLibrary : UBlueprintFunctionLibrary
local ULyricTinySoundFontLibrary = {}

---@param Channel uint8
---@param Program uint8
function ULyricTinySoundFontLibrary:ProgramChange(Channel, Program) end
---@param Channel uint8
---@param Bend uint8
function ULyricTinySoundFontLibrary:PitchBend(Channel, Bend) end
---@param Channel uint8
function ULyricTinySoundFontLibrary:PedalOn(Channel) end
---@param Channel uint8
function ULyricTinySoundFontLibrary:PedalOff(Channel) end
---@param Channel uint8
---@param Key uint8
---@param Velocity uint8
function ULyricTinySoundFontLibrary:NoteOn(Channel, Key, Velocity) end
---@param Channel uint8
---@param Key uint8
function ULyricTinySoundFontLibrary:NoteOff(Channel, Key) end
---@param Path FString
function ULyricTinySoundFontLibrary:LoadSoundFont(Path) end
function ULyricTinySoundFontLibrary:IsRendering() end
function ULyricTinySoundFontLibrary:GetGenerateProgress() end
---@param MidiPath FString
---@param SfPath FString
---@param Path FString
---@param Delay float
function ULyricTinySoundFontLibrary:GenerateAudio(MidiPath, SfPath, Path, Delay) end
---@param Channel uint8
---@param Control uint8
---@param Value uint8
function ULyricTinySoundFontLibrary:ControlChange(Channel, Control, Value) end
function ULyricTinySoundFontLibrary:AllNotesOff() end


