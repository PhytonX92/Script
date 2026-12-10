local GAME_PACKAGE = "com.hyperkani.bomberfriends"

local info = gg.getTargetInfo()

if not info or info.packageName ~= GAME_PACKAGE then
gg.alert("incorrect Bomber Friends!")
    os.exit()
end
--gg.alert("Phyton ☆☆☆☆☆⚠  (Beta) ⚠ℹℹ☆☆")


--gg.alert("ℹ️Script Made By PhytonX.X\n\n⚠️Features exclusive to arm64-v8a [64-bit]\n\n⚠️Does not work on armeabi-v7a [32-bit]!")

function START()

    menu = gg.choice({
        "👤 ACCOUNT",
        "💳 CARDS",
        "🚩 CAMPAIGN",
        "ℹ️ INFORMATION",
        "❌ ALT F4"
    }, nil, [[
╔══════❖•ೋ°°ೋ•❖══════╗
•▶『☯︎Script For Bomber Friends☯︎』
•▶『☯︎ PhytonX.X☯︎』 
╚══════❖•ೋ°°ೋ•❖══════╝]])

    if menu == 1 then
        ACCOUNT()

    elseif menu == 2 then
        CARDS()

    elseif menu == 3 then
        CAMPAIGN()
        
        elseif menu == 4 then
        INFO()

    elseif menu == 5 then
    gg.toast("F")
    gg.alert("Thank for using my script👍")
        os.exit()
    end
end

function ACCOUNT()
    menu = gg.choice({
        "⭐️ SEASON PASS (⚠️OFF-LINE)",
        "🎟 Lucky Spin",
        "👀 X-Ray",
        "📸 FashionShow V2 (Unlock All Skins)",
        "⬅️ BACK"
    }, nil, "ACCOUNT MENU")

if menu == 1 then
        gg.alert ("SEASON PASS soon")
end

if menu == 2 then
        gg.alert("Lucky Spin")
end

    if menu == 3 then
        XRAY()
end

    if menu == 4 then
        FASHION_SHOW_V2()
end

if menu == 5 then
        START()
end
end

--Xray

local featureAtiva = false

function XRAY()

    local lib = "libMyGame.so"
    --local offset = 0x013A1ED5
    local offset = 0x1084675

    local ranges = gg.getRangesList(lib)

    if #ranges == 0 then
        gg.alert("Library not found!")
        return
    end

    local base = ranges[1].start

    local bytesON  = {0x09, 0x00, 0x71}
    local bytesOFF = {0x11, 0x00, 0x71}

    local bytes = featureAtiva and bytesOFF or bytesON

    local values = {}

    for i = 1, 3 do
        values[i] = {
            address = base + offset + i - 1,
            flags = gg.TYPE_BYTE,
            value = bytes[i]
        }
    end

    gg.setValues(values)

    featureAtiva = not featureAtiva

    if featureAtiva then
        gg.toast("X-Ray V2: ON")
    else
        gg.toast("X-Ray V2: OFF")
    end
end

--Fashion

local featureAtiva = false

function FASHION_SHOW_V2()

    local lib = "libMyGame.so"
    local offset = 0x013A1ED5

    local ranges = gg.getRangesList(lib)

    if #ranges == 0 then
        gg.alert("Library not found!")
        return
    end

    local base = ranges[1].start

    local bytesON  = {0x00, 0x80, 0x52}
    local bytesOFF = {0x84, 0x41, 0x39}

    local bytes = featureAtiva and bytesOFF or bytesON

    local values = {}

    for i = 1, 3 do
        values[i] = {
            address = base + offset + i - 1,
            flags = gg.TYPE_BYTE,
            value = bytes[i]
        }
    end

    gg.setValues(values)

    featureAtiva = not featureAtiva

    if featureAtiva then
        gg.toast("Fashion Show V2: ON")
    else
        gg.toast("Fashion Show V2: OFF")
    end
end

function CARDS()
    menu = gg.choice({
        "💀 CURSE",
        "🧊 ICE",
        "🌞 FLASHBANG",
        "⬛️ BLACKOUT",
        "⬅️ BACK"
    }, nil, "CARDS MENU")
    if menu == 1 then
        gg.alert ("CURSE soon")
end

if menu == 2 then
        gg.alert("ICE soon")
end

    if menu == 3 then
        gg.alert("FLASHBANG soon")
end

    if menu == 4 then
        gg.alert("BLACKOUT soon")
end

if menu == 5 then
        START()
end
end

function CAMPAIGN()
    menu = gg.choice({
        "💰 Coins Visual",
        "🎟 Lucky Spin",
        "🚪 Room Unlock",
        "📦 InventoryHSJWK",
        "⬅️ BACK"
    }, nil, "CAMPAIGN MENU")
    
    if menu == 1 then
        gg.alert ("https://discord.gg/4XE5WqMjpx")
end

if menu == 2 then
        gg.alert("https://youtube.com/@phytonx.x")
end

    if menu == 3 then
        gg.alert("WhatsApp coming soon.")
end

    if menu == 4 then
        gg.alert("Telegram coming soon.")
end

if menu == 5 then
        START()
end
end

function INFO()
    menu = gg.choice({
        "🟦 Discord",
        "🟥 YouTube",
        "🟩 WhatsApp",
        "⬜️ Telegram",
        "⬅️ BACK"
    }, nil, "INFO MENU")
  
if menu == 1 then
        gg.alert ("https://discord.gg/4XE5WqMjpx")
end

if menu == 2 then
        gg.alert("https://youtube.com/@phytonx.x")
end

    if menu == 3 then
        gg.alert("WhatsApp coming soon.")
end

    if menu == 4 then
        gg.alert("Telegram coming soon.")
end

if menu == 5 then
        START()
end
end
    

while true do
    if gg.isVisible(true) then
        gg.setVisible(false)
        START()
    end
end
