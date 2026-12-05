local opened=false
local pending=nil
local function close() opened=false; SetNuiFocus(false,false); SendNUIMessage({action='close'}) end
local function open() opened=true; SetNuiFocus(true,true); SendNUIMessage({action='open',size=Config.UISize,swirlDuration=Config.SwirlDuration}) end
RegisterCommand(Config.Command,function() if opened then close() else open() end end,false)
RegisterCommand('teaaccept',function() if pending and GetGameTimer()<pending.expires then open(); SendNUIMessage({action='result',rows=pending.rows,shared=true}); pending=nil end end,false)
RegisterNUICallback('close',function(_,cb) close(); cb({ok=true}) end)
RegisterNUICallback('draw',function(d,cb) if opened then TriggerServerEvent('hextea:draw',tonumber(d.count)) end; cb({ok=true}) end)
RegisterNUICallback('share',function(d,cb) if opened then TriggerServerEvent('hextea:share',tonumber(d.target)) end; cb({ok=true}) end)
RegisterNetEvent('hextea:result',function(rows,shared) if opened then SendNUIMessage({action='result',rows=rows,shared=shared}) end end)
local function notice(msg) BeginTextCommandThefeedPost('STRING'); AddTextComponentSubstringPlayerName(msg); EndTextCommandThefeedPostTicker(false,false); if opened then SendNUIMessage({action='notice',message=msg}) end end
RegisterNetEvent('hextea:notice',notice)
RegisterNetEvent('hextea:offer',function(src,rows) pending={rows=rows,expires=GetGameTimer()+30000}; notice('Tea reading offered by player '..src..'. Type /teaaccept within 30 seconds.') end)
AddEventHandler('onResourceStop',function(r) if r==GetCurrentResourceName() then SetNuiFocus(false,false) end end)
