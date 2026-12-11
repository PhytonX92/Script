--function START()
--end

--script dentro do raw.githubusercontent.com
--basic model

gg.alert("R. Test")

function START()

    menu = gg.choice({
        "👤 ACCOUNT",
        "💳 CARDS",
        --"🚩 CAMPAIGN",
       --"ℹ️ INFORMATION",
        "❌ ALT F4"
    }, nil, "Made By *You*")

    if menu == 1 then
        ACCOUNT()

    elseif menu == 2 then
        CARDS()

    elseif menu == 3 then
    gg.toast("F")
    gg.alert("Thank for using my script👍")
        os.exit()
    
end
end

function ACCOUNT()
menu = gg.choice({"💬ALERT ACC", "⬅️back"}, nil, "--ACC MENU--")

if menu == 1 then
gg.alert("ACCOUNT MENU **Toast**")
end
if menu == 2 then
START()
end
end

function CARDS()
menu = gg.choice({"2️⃣CARD **Toast**", "⬅️volt"}, nil, "--Menu 2--")

if menu == 1 then
gg.alert("***--Toasted--***")
end
if menu == 2 then
START()
end
end

while true do
    if gg.isVisible(true) then
        gg.setVisible(false)
        START()
    end
end
