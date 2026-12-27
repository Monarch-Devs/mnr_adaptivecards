fx_version 'cerulean'
game 'gta5'

name 'mnr_adaptivecards'
description 'Adaptive cards login extention for Monarch Framework'
author 'IlMelons'
version '1.1.0'
repository 'https://github.com/Monarch-Devs/mnr_adaptivecards'
checker 'https://raw.githubusercontent.com/Monarch-Devs/mnr_adaptivecards/refs/heads/main/version.json'

server_scripts {
    '@mnr_api/api.lua',
    'config/*.lua',
    'server/*.lua',
}