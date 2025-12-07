--[[
    Report System
    Author: Jannik | MünchenRP
    Discord: https://discord.gg/j3SDrQxCmh
]]

fx_version 'cerulean'
game 'gta5'

name 'report_system'
author 'Jannik | MünchenRP'
description 'NUI-basiertes Report System für FiveM (ESX)'
version '1.0.0'
lua54 'yes'

shared_scripts {
    'config.lua'
}

client_scripts {
    'client/client.lua'
}

server_scripts {
    '@mysql-async/lib/MySQL.lua',
    '@es_extended/imports.lua',
    'server/server.lua'
}

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/app.js'
}