--[[
    Report System
    Author: Jannik | MünchenRP
    Discord: https://discord.gg/j3SDrQxCmh
]]

local Reports = {}

RegisterNetEvent('mrp_reports:openNui', function(serverReports)
    Reports = serverReports or {}
    SetNuiFocus(true, true)
    SendNUIMessage({
        action = "open",
        reports = Reports
    })
end)

RegisterNetEvent('mrp_reports:setReports', function(serverReports)
    Reports = serverReports or {}
    SendNUIMessage({
        action = "setReports",
        reports = Reports
    })
end)

RegisterNetEvent('mrp_reports:updateReport', function(report)
    local updated = false
    for i, r in ipairs(Reports) do
        if r.id == report.id then
            Reports[i] = report
            updated = true
            break
        end
    end
    if not updated then
        Reports[#Reports+1] = report
    end

    SendNUIMessage({
        action = "setReports",
        reports = Reports
    })
end)

RegisterNetEvent('mrp_reports:notifyNewReport', function(id, name, src, text)
    SendNUIMessage({
        action = "notifyNew",
        id = id,
        name = name,
        src = src,
        text = text
    })
end)

RegisterCommand('report', function(source, args)
    local text = table.concat(args, " ")
    TriggerServerEvent('mrp_reports:create', text)
end)

RegisterNetEvent('mrp_reports:tpTo', function(target)
    local playerPed = PlayerPedId()
    local targetPed = GetPlayerPed(GetPlayerFromServerId(target))
    if targetPed == 0 then return end

    local coords = GetEntityCoords(targetPed)
    SetEntityCoords(playerPed, coords.x, coords.y, coords.z + 1.0, false, false, false, true)
end)

RegisterNetEvent('mrp_reports:bringHere', function(adminId)
    local adminPed = GetPlayerPed(GetPlayerFromServerId(adminId))
    if adminPed == 0 then return end

    local coords = GetEntityCoords(adminPed)
    local playerPed = PlayerPedId()
    SetEntityCoords(playerPed, coords.x, coords.y, coords.z + 1.0, false, false, false, true)
end)

RegisterNUICallback('close', function(data, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({ action = "hide" })
    cb('ok')
end)

RegisterNUICallback('takeReport', function(data, cb)
    if data and data.id then
        TriggerServerEvent('mrp_reports:takeReport', data.id)
    end
    cb('ok')
end)

RegisterNUICallback('closeReport', function(data, cb)
    if data and data.id then
        TriggerServerEvent('mrp_reports:closeReport', data.id)
    end
    cb('ok')
end)

RegisterNUICallback('tpTo', function(data, cb)
    if data and data.id then
        TriggerServerEvent('mrp_reports:teleportToPlayer', data.id)
    end
    cb('ok')
end)

RegisterNUICallback('bring', function(data, cb)
    if data and data.id then
        TriggerServerEvent('mrp_reports:bringPlayer', data.id)
    end
    cb('ok')
end)