---@meta

---@class FMidiDevice
---@field Name FString
---@field Port uint8
local FMidiDevice = {}



---@class UMidiInterface : UBlueprintFunctionLibrary
local UMidiInterface = {}

---@param data TArray<uint8>
function UMidiInterface:SendMidiRaw(data) end
---@param Event FMidiEvent
function UMidiInterface:SendMidiEvent(Event) end
---@param Port uint8
function UMidiInterface:OpenMidiOutput(Port) end
function UMidiInterface:isOutputOpen() end
---@param Input TArray<FMidiDevice>
---@param Output TArray<FMidiDevice>
function UMidiInterface:GetMidiDevices(Input, Output) end
function UMidiInterface:CloseMidiOutput() end


---@class UMidiInterfaceComponent : UActorComponent
---@field OnReceiveEvent FMidiInterfaceComponentOnReceiveEvent
---@field OnReceiveSysExEvent FMidiInterfaceComponentOnReceiveSysExEvent
---@field OnReceiveClockEvent FMidiInterfaceComponentOnReceiveClockEvent
local UMidiInterfaceComponent = {}

---@param data TArray<uint8>
function UMidiInterfaceComponent:SendRaw(data) end
---@param Event FMidiEvent
function UMidiInterfaceComponent:Send(Event) end
---@param Port uint8
function UMidiInterfaceComponent:OpenOutput(Port) end
---@param Port uint8
function UMidiInterfaceComponent:OpenInput(Port) end
function UMidiInterfaceComponent:CloseOutput() end
function UMidiInterfaceComponent:CloseInput() end


