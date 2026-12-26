---@meta

---@class UBP_PlayOptions_C : USaveGame
---@field bBackground boolean
---@field BackgroundDim float
---@field BackgroundGuide float
---@field BackgroundGradient float
---@field bNotes boolean
---@field bNotes3D boolean
---@field Notes3D float
---@field NoteSpeed float
---@field bBarLines boolean
---@field bEmbers boolean
---@field bKeys boolean
---@field bKeysAnimated boolean
---@field KeysOverhang float
---@field KeyLighting float
---@field bHalo boolean
---@field bFlame boolean
---@field bCounter boolean
---@field bWatermark boolean
---@field HaloColor FColor
---@field Edited FBP_PlayOptions_CEdited
---@field RenderSampling float
---@field ['Enqueue Save'] FBP_PlayOptions_CEnqueue Save
---@field CameraZoom FIntPoint
---@field CameraSaturation float
---@field CameraParallax float
---@field BackgroundPostBlur float
---@field BackgroundPostDim float
---@field CameraContrast float
---@field CameraBloomIntensity float
---@field CameraBloomSize float
---@field Options TMap<FName, float>
---@field bPlasma boolean
---@field bRays boolean
local UBP_PlayOptions_C = {}

---@param Name FName
---@param Property float
function UBP_PlayOptions_C:SetOption(Name, Property) end
---@param Name FName
---@param fallback float
---@param NewParam boolean
function UBP_PlayOptions_C:GetBool(Name, fallback, NewParam) end
---@param Name FName
---@param fallback float
---@param Int int32
function UBP_PlayOptions_C:GetInt(Name, fallback, Int) end
---@param Name FName
---@param Float float
function UBP_PlayOptions_C:GetFloat(Name, Float) end
---@param Name FName
---@param fallback float
---@param Float float
function UBP_PlayOptions_C:GetFloatWithFallback(Name, fallback, Float) end
---@param DyMat UMaterialInstanceDynamic
function UBP_PlayOptions_C:ApplyBackground(DyMat) end
---@param Value boolean
function UBP_PlayOptions_C:SetWatermark(Value) end
---@param Value boolean
function UBP_PlayOptions_C:SetCounter(Value) end
---@param Value boolean
function UBP_PlayOptions_C:SetFlame(Value) end
---@param Value boolean
function UBP_PlayOptions_C:SetHalo(Value) end
---@param Value boolean
function UBP_PlayOptions_C:SetKeys(Value) end
---@param Value boolean
function UBP_PlayOptions_C:SetEmbers(Value) end
---@param Value boolean
function UBP_PlayOptions_C:SetNotes(Value) end
---@param Value boolean
function UBP_PlayOptions_C:SetKeysAnimated(Value) end
---@param Value boolean
function UBP_PlayOptions_C:SetNotes3D(Value) end
function UBP_PlayOptions_C:Save() end
UBP_PlayOptions_C['Enqueue Save__DelegateSignature'] = function(self) end
function UBP_PlayOptions_C:Edited__DelegateSignature() end


