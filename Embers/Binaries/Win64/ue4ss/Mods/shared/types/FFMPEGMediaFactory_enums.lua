---@enum ERTSPTransport
local ERTSPTransport = {
    Default = 0,
    Udp = 1,
    UdpMulticast = 2,
    Tcp = 3,
    Http = 4,
    Https = 5,
    ERTSPTransport_MAX = 6,
}

---@enum ESynchronizationType
local ESynchronizationType = {
    AudioMaster = 0,
    VideoMaster = 1,
    ExternalClock = 2,
    ESynchronizationType_MAX = 3,
}

