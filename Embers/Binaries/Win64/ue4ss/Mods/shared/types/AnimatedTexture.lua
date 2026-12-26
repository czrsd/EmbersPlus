---@meta

---@class UAnimatedGIFDecoder : UAnimatedTextureSource
---@field GlobalWidth uint32
---@field GlobalHeight uint32
---@field background uint8
---@field Duration float
local UAnimatedGIFDecoder = {}



---@class UAnimatedTexture2D : UTexture
---@field AddressX TextureAddress
---@field AddressY TextureAddress
---@field SupportsTransparency boolean
---@field DefaultFrameDelay float
---@field PlayRate float
---@field bLooping boolean
---@field AnimSource UAnimatedTextureSource
---@field bPlaying boolean
local UAnimatedTexture2D = {}

function UAnimatedTexture2D:stop() end
---@param NewRate float
function UAnimatedTexture2D:SetPlayRate(NewRate) end
---@param bNewLooping boolean
function UAnimatedTexture2D:SetLooping(bNewLooping) end
function UAnimatedTexture2D:PlayFromStart() end
function UAnimatedTexture2D:Play() end
function UAnimatedTexture2D:IsPlaying() end
function UAnimatedTexture2D:IsLooping() end
function UAnimatedTexture2D:GetPlayRate() end
function UAnimatedTexture2D:GetAnimationLength() end


---@class UAnimatedTextureSource : UObject
local UAnimatedTextureSource = {}


---@class UMaterialExpressionTextureSampleParameterAnim : UMaterialExpressionTextureSampleParameter
local UMaterialExpressionTextureSampleParameterAnim = {}


