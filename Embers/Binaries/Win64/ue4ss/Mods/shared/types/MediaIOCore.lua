---@meta

---@class FMediaCaptureOptions
---@field Crop EMediaCaptureCroppingType
---@field CustomCapturePoint FIntPoint
---@field bResizeSourceBuffer boolean
---@field bSkipFrameWhenRunningExpensiveTasks boolean
local FMediaCaptureOptions = {}



---@class FMediaIOConfiguration
---@field bIsInput boolean
---@field MediaConnection FMediaIOConnection
---@field MediaMode FMediaIOMode
local FMediaIOConfiguration = {}



---@class FMediaIOConnection
---@field Device FMediaIODevice
---@field protocol FName
---@field TransportType EMediaIOTransportType
---@field QuadTransportType EMediaIOQuadLinkTransportType
---@field PortIdentifier int32
local FMediaIOConnection = {}



---@class FMediaIODevice
---@field DeviceName FName
---@field DeviceIdentifier int32
local FMediaIODevice = {}



---@class FMediaIOInputConfiguration
---@field MediaConfiguration FMediaIOConfiguration
---@field InputType EMediaIOInputType
---@field KeyPortIdentifier int32
local FMediaIOInputConfiguration = {}



---@class FMediaIOMode
---@field FrameRate FFrameRate
---@field Resolution FIntPoint
---@field Standard EMediaIOStandardType
---@field DeviceModeIdentifier int32
local FMediaIOMode = {}



---@class FMediaIOOutputConfiguration
---@field MediaConfiguration FMediaIOConfiguration
---@field OutputType EMediaIOOutputType
---@field KeyPortIdentifier int32
---@field OutputReference EMediaIOReferenceType
---@field ReferencePortIdentifier int32
local FMediaIOOutputConfiguration = {}



---@class UFileMediaCapture : UMediaCapture
local UFileMediaCapture = {}


---@class UFileMediaOutput : UMediaOutput
---@field WriteOptions FImageWriteOptions
---@field FilePath FDirectoryPath
---@field BaseFileName FString
---@field bOverrideDesiredSize boolean
---@field DesiredSize FIntPoint
---@field bOverridePixelFormat boolean
---@field DesiredPixelFormat EFileMediaOutputPixelFormat
local UFileMediaOutput = {}



---@class UMediaCapture : UObject
---@field OnStateChanged FMediaCaptureOnStateChanged
---@field MediaOutput UMediaOutput
---@field CapturingRenderTarget UTextureRenderTarget2D
local UMediaCapture = {}

---@param RenderTarget UTextureRenderTarget2D
function UMediaCapture:UpdateTextureRenderTarget2D(RenderTarget) end
---@param bAllowPendingFrameToBeProcess boolean
function UMediaCapture:StopCapture(bAllowPendingFrameToBeProcess) end
---@param InMediaOutput UMediaOutput
function UMediaCapture:SetMediaOutput(InMediaOutput) end
function UMediaCapture:GetState() end
function UMediaCapture:GetDesiredSize() end
function UMediaCapture:GetDesiredPixelFormat() end
---@param RenderTarget UTextureRenderTarget2D
---@param CaptureOptions FMediaCaptureOptions
function UMediaCapture:CaptureTextureRenderTarget2D(RenderTarget, CaptureOptions) end
---@param CaptureOptions FMediaCaptureOptions
function UMediaCapture:CaptureActiveSceneViewport(CaptureOptions) end


---@class UMediaOutput : UObject
---@field NumberOfTextureBuffers int32
local UMediaOutput = {}

---@param OutFailureReason FString
function UMediaOutput:Validate(OutFailureReason) end
function UMediaOutput:CreateMediaCapture() end


