require "Libraries/CYK/Sandboxing/WaveBegin" -- NEEDED FOR CYK TO RUN PROPERLY

Arena.Resize(60, 45)
wavetimer = 0
bullet = CreateProjectile("knifeU", 240, -80)
bullet1 = CreateProjectile("knifeD", 320, -10)
bullet2 = CreateProjectile("knifeU", 400, -80)
bullet3 = CreateProjectile("knifeD", 480, -10)
bullet4 = CreateProjectile("knifeU", 560, -80)
bullet5 = CreateProjectile("knifeD", 640, -10)
bullet6 = CreateProjectile("knifeU", 720, -80)
bullet7 = CreateProjectile("knifeD", 800, -10)
bullet8 = CreateProjectile("knifeU", 880, -80)
bullet10 = CreateProjectile("knifeD", 0, 1040)
bullet11 = CreateProjectile("knifeD", -20, 1175)
bullet12 = CreateProjectile("knifeD", 20, 1175)

function Update()
	if wavetimer < 60 then
		bullet.Move(-5, 0)
		bullet1.Move(-5, 0)
		bullet2.Move(-5, 0)
		bullet3.Move(-5, 0)
		bullet4.Move(-5, 0)
		bullet5.Move(-5, 0)
		bullet6.Move(-5, 0)
		bullet7.Move(-5, 0)
		bullet8.Move(-5, 0)
		bullet10.Move(0, -6)
		bullet11.Move(0, -6)
		bullet12.Move(0, -6)
	end	
end

require "Libraries/CYK/Sandboxing/WaveEnd" -- NEEDED FOR CYK TO RUN PROPERLY