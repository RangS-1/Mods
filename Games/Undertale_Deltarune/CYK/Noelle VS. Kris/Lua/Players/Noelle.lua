return function(newENV)
_ENV = newENV
----- DO NOT MODIFY ABOVE -----

hp = 166
atk = 5
def = 1

-- CYK variables
mag = 19                                                  -- MAGIC stat of the Player
powers = { "Kindness", "Fluffiness" }                     -- Powers of the Player (Unused)
abilities = { "SleepMist", "Heal Prayer" , "IceShock", "SnowGrave" } -- Abilities of the Player. If the Player has "Act", he won't be able to use spells!
playerColor = { 1, 1, 0 }                                 -- Color used in this Player's main UI
atkBarColor = { .5, .5, 0 }                                -- Color used in this Player's atk bar
damageColor = { 255/255, 255/255, 255/255 }               -- Color used in this Player's damage text

AddSpell("Heal Prayer", "Heal Ally", 45, "Player")
AddSpell("SleepMist", "Spare TIRED foe", 10, "Enemy")
AddSpell("IceShock", "ICE damage", 45, "Enemy")
AddSpell("SnowGrave", "FATAL", 100, "Enemy")

-- Check the "Special Variables" page of the documentation to learn how to modify this mess
animations = {
    Defend =        { { 0, 1, 2, 3, 4, 5 },                                 1 / 15, { loop = "ONESHOT", targetShift = { -14, 11 } } },
    Down =          { { 0, 1 },                                             2 / 15, { loop = "ONESHOT" },                           },
    EndBattle =     { { 0, 1, 2, 3, 4, 5, 6, 7 },                           2 / 15, { loop = "ONESHOT" }                            },
    Fight =         { { 0, 1, 2, 3, 4 },                                    1 / 15, { loop = "ONESHOT" }                            },
    Hurt =          { { 0 },                                                1,      { next = "Idle" },                              },
    Idle =          { { 0, 1, 2, 3, 4 },                                    2 / 15, { targetShift = { -14, 11 } },                  },
    Intro =         { { 0, 1, 2, 3, 4, 5, 6, 7, 8 }           ,             1 / 15, { next = "Idle" }                               },
    Item =          { { 0, 1, 2, 3, 4, 5, 0, 6, 7, 8, 9 },                  1 / 15, { next = "Idle" }                               },
    Magic =         { { 0, 1, 2, 3, 4, 5, 6, 7, 8 },                        3 / 15, { next = "Idle" }                               },
    PrepareAct =    { { 0, 1 },                                             2 / 15, { loop = "ONESHOT" },                           },
    PrepareItem =   { { 0, 1 },                                             2 / 15, { loop = "ONESHOT" },                           },
    PrepareSpare =  { { 0 },                                                1,      { loop = "ONESHOT" },                           },
    PrepareFight =  { { 0 },                                                1,      { loop = "ONESHOT" },                           },
    Spare =         { { 0, 1, 2, 3, 4},                                     1 / 15, { next = "Idle"  }                              },
    SliceAnim =     { { 0, 1, 2, 3 },                                       2 / 15, { loop = "ONESHOTEMPTY" }                       },
    Snowgrave =     { { 0, 1, 2, 3 },                                       2 / 15, { loop = "ONESHOT" }                            },
    Orb =           { { 0, 1, 2, 3 },                                       2 / 15, { loop = "ONESHOTEMPTY" }                       },
}

-- Started when this Player casts a spell through the MAGIC command
-- The first local variables are here to help you know what is what
function HandleCustomSpell(target, spell)
    local spellData = CYK.spells[spell]

    local text = ""
    if spell == "SleepMist" then
        Audio.PlaySound("pacify")
        if target.tired then
            target.TrySpare()
        else
            text = "\nBut " .. target.name .. " was not [color:00b2ff]TIRED[color:ffffff]..."
        end
    elseif spell == "Heal Prayer" then
        target.Heal(mag * 1000)
    elseif spell == "IceShock" then
        Audio.PlaySound("icespell")
        Attack(target, 5)
    elseif spell == "SnowGrave" then
        text = {"[noskip]" .. name .. " casts " .. subAction .. "!" .. "\n[music:pause][speed:.5]But it wasn't enough.[w:30][music:unpause]"}
    end
    if (spell ~= "SnowGrave") then
        text = {name .. " casts " .. subAction .. "!" .. text }
    end
    BattleDialog(text)
end

-- Function called whenever this entity's animation is changed.
-- Make it return true if you want the newAnim animation to be played, otherwise do your own stuff here!
function HandleAnimationChange(newAnim) end

----- DO NOT MODIFY BELOW -----
end