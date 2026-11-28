require "Libraries/CYK/Sandboxing/WaveBegin" -- NEEDED FOR CYK TO RUN PROPERLY
Encounter.SetVar("wavetimer", 5)

wavetimer = 0
bullet = CreateProjectile("bone2", 100, -35)
bullet1 = CreateProjectile("bone2", -100, -35)
bullet2 = CreateProjectile("bone2", 100, 50)
bullet3 = CreateProjectile("bone2", -100, 50)  --end
bullet4 = CreateProjectile("bone2", 140, -25)
bullet5 = CreateProjectile("bone2", -140, -25)
bullet6 = CreateProjectile("bone2", 140, 60)
bullet7 = CreateProjectile("bone2", -140, 60)  --end
bullet8 = CreateProjectile("bone2", 180, -35)
bullet9 = CreateProjectile("bone2", -180, -35)
bullet10 = CreateProjectile("bone2", 180, 50)
bullet11 = CreateProjectile("bone2", -180, 50)  --end
bullet12 = CreateProjectile("bone2", 220, -25)
bullet13 = CreateProjectile("bone2", -220, -25)
bullet14 = CreateProjectile("bone2", 220, 60)
bullet15 = CreateProjectile("bone2", -220, 60)  --end
bullet16 = CreateProjectile("bone2", 260, -15)
bullet17 = CreateProjectile("bone2", -260, -15)
bullet18 = CreateProjectile("bone2", 260, 70)
bullet19 = CreateProjectile("bone2", -260, 70)  --end
bullet20 = CreateProjectile("bone2", 300, -25)
bullet21 = CreateProjectile("bone2", -300, -25)
bullet22 = CreateProjectile("bone2", 300, 60)
bullet23 = CreateProjectile("bone2", -300, 60)  --end
bullet24 = CreateProjectile("bone2", 340, -35)
bullet25 = CreateProjectile("bone2", -340, -35)
bullet26 = CreateProjectile("bone2", 340, 50)
bullet27 = CreateProjectile("bone2", -340, 50)  --end
bullet28 = CreateProjectile("bone2", 380, -25)
bullet29 = CreateProjectile("bone2", -380, -25)
bullet30 = CreateProjectile("bone2", 380, 60)
bullet31 = CreateProjectile("bone2", -380, 60)  --end
bullet32 = CreateProjectile("bone2", 420, -15)
bullet33 = CreateProjectile("bone2", -420, -15)
bullet34 = CreateProjectile("bone2", 420, 70)
bullet35 = CreateProjectile("bone2", -420, 70)  --end
bullet36 = CreateProjectile("bone2", 460, -25)
bullet37 = CreateProjectile("bone2", -460, -25)
bullet38 = CreateProjectile("bone2", 460, 60)
bullet39 = CreateProjectile("bone2", -460, 60)  --end

function Update()
	if wavetimer < 60 then
		bullet.Move(-2, 0)
		bullet1.Move(2, 0)
		bullet2.Move(-2, 0)
		bullet3.Move(2, 0) --end1
		bullet4.Move(-2, 0)
		bullet5.Move(2, 0)
		bullet6.Move(-2, 0)
		bullet7.Move(2, 0) --end2
		bullet8.Move(-2, 0)
		bullet9.Move(2, 0)
		bullet10.Move(-2, 0)
		bullet11.Move(2, 0)
		bullet12.Move(-2, 0)
		bullet13.Move(2, 0)
		bullet14.Move(-2, 0)
		bullet15.Move(2, 0)
		bullet16.Move(-2, 0)
		bullet17.Move(2, 0)
		bullet18.Move(-2, 0)
		bullet19.Move(2, 0)
		bullet20.Move(-2, 0)
		bullet21.Move(2, 0)
		bullet22.Move(-2, 0)
		bullet23.Move(2, 0)
		bullet24.Move(-2, 0)
		bullet25.Move(2, 0)
		bullet26.Move(-2, 0)
		bullet27.Move(2, 0)
		bullet28.Move(-2, 0)
		bullet29.Move(2, 0)
		bullet30.Move(-2, 0)
		bullet31.Move(2, 0)
		bullet32.Move(-2, 0)
		bullet33.Move(2, 0)
		bullet34.Move(-2, 0)
		bullet35.Move(2, 0)
		bullet36.Move(-2, 0)
		bullet37.Move(2, 0)
		bullet38.Move(-2, 0)
		bullet39.Move(2, 0)
	end	
end	

function OnHit()
    return 2 - math.random(1), 0.000000000000000000001
end

require "Libraries/CYK/Sandboxing/WaveEnd" -- NEEDED FOR CYK TO RUN PROPERLY