require "Libraries/CYK/Sandboxing/WaveBegin" -- NEEDED FOR CYK TO RUN PROPERLY

Arena.Resize(90, 90)
wavetimer = 0
bullet = CreateProjectile("knifeL", 280, -20)
bullet1 = CreateProjectile("knifeR", -280, -20)
bullet2 = CreateProjectile("knifeD", 0, 280)
bullet3 = CreateProjectile("knifeU", 0, -280) ----pin
bullet4 = CreateProjectile("knifeD", 40, -20)
bullet5 = CreateProjectile("knifeU", -40, -20)
bullet6 = CreateProjectile("knifeL", 0, 20)
bullet7 = CreateProjectile("knifeR", 0, -60) ----pin
bullet8 = CreateProjectile("knifeL", 580, 0)
bullet9 = CreateProjectile("knifeR", -580, -40)
bullet10 = CreateProjectile("knifeD", 20, 580)
bullet11 = CreateProjectile("knifeU", -20, -580)

function Update()
	if wavetimer < 60 then
		bullet.Move(-5, 0)
		bullet1.Move(5, 0)
		bullet2.Move(0, -5)
		bullet3.Move(0, 5)
		bullet8.Move(-5, 0)
		bullet9.Move(5, 0)
		bullet10.Move(0, -5)
		bullet11.Move(0, 5)
	end
end	

require "Libraries/CYK/Sandboxing/WaveEnd" -- NEEDED FOR CYK TO RUN PROPERLY