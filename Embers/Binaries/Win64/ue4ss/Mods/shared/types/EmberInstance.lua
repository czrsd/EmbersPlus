---@meta

---@class UEmberInstance_C : UEmbersGameInstanceBase
---@field UberGraphFrame FPointerToUberGraphFrame
---@field NoteHit FEmberInstance_CNoteHit
---@field DiscordID FString
---@field IntentActions TMap<EIntent::Type, FString>
---@field midiFile FString
---@field NoteOff FEmberInstance_CNoteOff
---@field BackgroundImagePath FString
---@field BackgroundimageLabel FText
---@field Source_AnimatedBackground UFileMediaSource
---@field Player_AnimatedBackground UMediaPlayer
---@field ['Navigate Back'] FEmberInstance_CNavigate Back
---@field M_BG UMaterialInstanceDynamic
---@field BG_Shade float
---@field ['Note Mats'] TArray<UMaterialInstanceDynamic>
---@field CacheMIDI FEmberInstance_CCacheMIDI
---@field MIDICached FEmberInstance_CMIDICached
---@field DefaultNoteColors TArray<FLinearColor>
---@field ['Key Mats Long'] TArray<UMaterialInstanceDynamic>
---@field ['Key Mats Short'] TArray<UMaterialInstanceDynamic>
---@field DefaultKeyColorTop TArray<FLinearColor>
---@field DefaultKeyColorBase TArray<FLinearColor>
---@field ['Current Directory'] FString
---@field ImageSet FEmberInstance_CImageSet
---@field MIDINotesData TMap<int32, FNoteEvents>
---@field MIDINotesSequenced TArray<FNoteEvent>
---@field OptionNotesEnabled boolean
---@field OptionParticlesEnabled boolean
---@field BuildTier EBuildTier::Type
---@field ['Va Rest Request'] UVaRestRequestJSON
---@field NoteSpeed float
---@field BarColor FLinearColor
---@field StyleMan UBP_StyleMan_C
---@field PlayOptions UBP_PlayOptions_C
---@field EmbersCache UBP_EmbersCache_C
---@field UpgradeWidget UUpgradeWidget_C
---@field Supporters TMap<FString, EBuildTier::Type>
---@field DiscordDialog UW_DialogConfirmBox_C
---@field RenderFramerate float
---@field RenderPath FString
---@field RenderOptions FEmbersRecordOptions
---@field EmbersVersion FString
---@field PlayMode EPlayMode::Type
---@field FrameNumber int64
---@field ProgramResolution FIntPoint
---@field LatestVersion FString
local UEmberInstance_C = {}

---@param Size int32
UEmberInstance_C['Resize All Mats'] = function(self, Size) end
---@param Slot int32
---@param color1 FLinearColor
---@param color2 FLinearColor
function UEmberInstance_C:GetNoteColors(Slot, color1, color2) end
---@param Size int32
UEmberInstance_C['Resize Key Mats'] = function(self, Size) end
---@param Size int32
UEmberInstance_C['Resize Note Mats'] = function(self, Size) end
function UEmberInstance_C:ColorSize() end
function UEmberInstance_C:ClearPlay() end
function UEmberInstance_C:ErrorOut() end
UEmberInstance_C['--- OTHER ---'] = function(self) end
---@param Tier EBuildTier::Type
function UEmberInstance_C:GetBuildTier(Tier) end
UEmberInstance_C['--- TIERS ---'] = function(self) end
---@param ParticlesEnabled boolean
function UEmberInstance_C:GetOptionParticlesEnabled(ParticlesEnabled) end
---@param Brightness__0__1_ float
UEmberInstance_C['Set BG Brightness'] = function(self, Brightness__0__1_) end
---@param Index int32
---@param Top_Color FLinearColor
---@param Bottom_Color FLinearColor
function UEmberInstance_C:SetKeyColor(Index, Top_Color, Bottom_Color) end
---@param Index int32
---@param Base_Color FLinearColor
---@param Accent_Color FLinearColor
function UEmberInstance_C:SetNoteColor(Index, Base_Color, Accent_Color) end
---@param Tint float
function UEmberInstance_C:SetNoteTint(Tint) end
---@param NoteSpeed float
function UEmberInstance_C:SetNoteSpeed(NoteSpeed) end
UEmberInstance_C['--- CUSTOMS ---'] = function(self) end
UEmberInstance_C['Clear all saves'] = function(self) end
UEmberInstance_C['--- SAVES ---'] = function(self) end
function UEmberInstance_C:ChangeDirCheck() end
function UEmberInstance_C:DirDirs() end
function UEmberInstance_C:DirFiles() end
function UEmberInstance_C:DirUp() end
UEmberInstance_C['--- DIRS ---'] = function(self) end
---@param WindowMode EWindowMode::Type
function UEmberInstance_C:SetWindowmode(WindowMode) end
---@param WindowMode EWindowMode::Type
function UEmberInstance_C:GetWindowmode(WindowMode) end
---@param Target_Framerate float
function UEmberInstance_C:SetFrameRate(Target_Framerate) end
---@param Target_Framerate float
function UEmberInstance_C:GetFrameRate(Target_Framerate) end
UEmberInstance_C['--- GAME OPTS ---'] = function(self) end
UEmberInstance_C['BG Clear'] = function(self) end
---@param Path FString
UEmberInstance_C['BG Set'] = function(self, Path) end
---@param Path FString
---@param IsSet boolean
UEmberInstance_C['BG Get'] = function(self, Path, IsSet) end
UEmberInstance_C['--- BG ---'] = function(self) end
UEmberInstance_C['MIDI Clear'] = function(self) end
UEmberInstance_C['MIDI Read'] = function(self) end
---@param Path FString
UEmberInstance_C['MIDI Set'] = function(self, Path) end
---@param Path FString
---@param IsSet boolean
UEmberInstance_C['MIDI Get'] = function(self, Path, IsSet) end
UEmberInstance_C['--- MIDI ---'] = function(self) end
---@param SaveGame USaveGame
---@param bSuccess boolean
function UEmberInstance_C:Completed_45781A0543B2C72CA7D7B48A9BCCEA18(SaveGame, bSuccess) end
function UEmberInstance_C:ReceiveInit() end
function UEmberInstance_C:ReceiveShutdown() end
---@param Tier EBuildTier::Type
UEmberInstance_C['Discord Tier Update'] = function(self, Tier) end
UEmberInstance_C['Play Option Changed'] = function(self) end
UEmberInstance_C['Play Option Save'] = function(self) end
UEmberInstance_C['Discord join server'] = function(self) end
---@param EntryPoint int32
function UEmberInstance_C:ExecuteUbergraph_EmberInstance(EntryPoint) end
---@param Base64 FString
---@param IsUnique boolean
function UEmberInstance_C:ImageSet__DelegateSignature(Base64, IsUnique) end
function UEmberInstance_C:MIDICached__DelegateSignature() end
function UEmberInstance_C:CacheMIDI__DelegateSignature() end
UEmberInstance_C['Navigate Back__DelegateSignature'] = function(self) end
---@param Index uint8
---@param Slot int32
function UEmberInstance_C:NoteOff__DelegateSignature(Index, Slot) end
---@param Midi FMidiEvent
---@param Track int32
function UEmberInstance_C:NoteHit__DelegateSignature(Midi, Track) end


