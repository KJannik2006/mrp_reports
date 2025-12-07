--[[
    Report System
    Author: Jannik | MünchenRP
    Discord: https://discord.gg/j3SDrQxCmh
]]

Config = {}

-- Discord Webhook für Reports
Config.WebhookUrl = "DEIN_DISCORD_WEBHOOK_HIER"

-- ESX Gruppen, die /reports nutzen dürfen (xPlayer.getGroup())
Config.StaffGroups = {
    ['mod']           = true,
    ['admin']         = true,
    ['superadmin']    = true,
    ['projektleitung'] = true
}

-- Sollen Reports zusätzlich in DB gespeichert werden?
Config.UseDatabase = true

-- Tabellenname für DB
Config.ReportTable = "mrp_reports"