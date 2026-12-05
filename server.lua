local last, readings, shares, seen = {}, {}, {}, {}
local function notify(src,msg) TriggerClientEvent('hextea:notice',src,msg) end
RegisterNetEvent('hextea:draw',function(count)
 local src=source
 if type(count)~='number' or not Config.ReadingSizes[count] then return end
 local now=os.time()
 if last[src] and now-last[src]<Config.Cooldown then return notify(src,'Please wait before reading again.') end
 local enabled, names = {}, {}
 for _,o in ipairs(Outcomes) do
  local weight=tonumber(Config.Weights[o.id]) or 1
  local name=o.name:lower():gsub('^%s+',''):gsub('%s+$','')
  if weight>0 and not names[name] then
   names[name]=true; enabled[#enabled+1]={o=o,w=weight,key=name}
  end
 end
 if #enabled<count then return notify(src,'Not enough enabled symbols.') end
 local history=seen[src] or {}; seen[src]=history
 local result, selected={},{}
 for i=1,count do
  local pool={}
  for _,v in ipairs(enabled) do
   if not history[v.key] and not selected[v.key] then pool[#pool+1]=v end
  end
  if #pool==0 then
   history={}; seen[src]=history
   for _,v in ipairs(enabled) do
    if not selected[v.key] then pool[#pool+1]=v end
   end
  end
  local total=0; for _,v in ipairs(pool) do total=total+v.w end
  local pick=math.random()*total; local idx=#pool
  for j,v in ipairs(pool) do pick=pick-v.w; if pick<=0 then idx=j; break end end
  local v=pool[idx]; result[i]=v.o; history[v.key]=true; selected[v.key]=true
 end
 last[src]=now; readings[src]=result
 TriggerClientEvent('hextea:result',src,result,false)
end)
RegisterNetEvent('hextea:share',function(target)
 local src=source; target=tonumber(target)
 if not target or target==src or not readings[src] or not GetPlayerName(target) then return end
 local now=os.time(); if shares[src] and now-shares[src]<3 then return end
 local a,b=GetPlayerPed(src),GetPlayerPed(target)
 if a==0 or b==0 or GetPlayerRoutingBucket(src)~=GetPlayerRoutingBucket(target) or #(GetEntityCoords(a)-GetEntityCoords(b))>Config.ShareDistance then return notify(src,'Player is not nearby.') end
 shares[src]=now; TriggerClientEvent('hextea:offer',target,src,readings[src]); notify(src,'Reading offered.')
end)
AddEventHandler('playerDropped',function() local s=source; last[s]=nil; readings[s]=nil; shares[s]=nil; seen[s]=nil end)
