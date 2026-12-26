---@meta

---@class FLocationServicesData
---@field Timestamp float
---@field Longitude float
---@field Latitude float
---@field HorizontalAccuracy float
---@field VerticalAccuracy float
---@field Altitude float
local FLocationServicesData = {}



---@class ULocationServices : UBlueprintFunctionLibrary
local ULocationServices = {}

function ULocationServices:StopLocationServices() end
function ULocationServices:StartLocationServices() end
---@param Accuracy ELocationAccuracy
function ULocationServices:IsLocationAccuracyAvailable(Accuracy) end
---@param Accuracy ELocationAccuracy
---@param UpdateFrequency float
---@param MinDistanceFilter float
function ULocationServices:InitLocationServices(Accuracy, UpdateFrequency, MinDistanceFilter) end
function ULocationServices:GetLocationServicesImpl() end
function ULocationServices:GetLastKnownLocation() end
function ULocationServices:AreLocationServicesEnabled() end


---@class ULocationServicesImpl : UObject
---@field OnLocationChanged FLocationServicesImplOnLocationChanged
local ULocationServicesImpl = {}



