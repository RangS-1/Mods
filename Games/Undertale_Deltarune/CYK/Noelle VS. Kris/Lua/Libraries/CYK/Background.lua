-- This library handles everything related to the background
return function(CYK, isActive, isFadeActive)
    local self = { }
	scale = 0.05
	rgb = 0
    self.isActive = isActive
    self.isFadeActive = isFadeActive

    if self.isActive then
        -- Hide that old UT
        CYK.hider = CreateSprite("px", "Background")
        CYK.hider.absx = 320
        CYK.hider.absy = 240
        CYK.hider.Scale(1640, 1480)
        CYK.hider.color = { 0, 0, 0 }

        -- Purple squarey background
        self.dir = { }

        for i = 1, 2 do
            local bg = CreateSprite("CreateYourKris/bg" .. (CYK.CrateYourKris and "Troll" or ""), "Background")
            bg.Scale(1000,1)
			bg.absx = 320 
            bg.absy = 318 + (i == 1 and 0 or -10)
            bg["startX"] = bg.absx
            bg["startY"] = bg.absy
            if i > 1 then
                bg.alpha = 0.6
            end
            table.insert(self, bg)
            table.insert(self.dir, i == 0.1 and 0.1 or 0.0)
        end
    end

    -- This black sprite is used to "fade" the background
    -- It's actually just this sprite's alpha changing so the background can be darker
    if self.isFadeActive then
        self.fade = CreateSprite("px", "Background")
        self.fade.absx = 320
        self.fade.absy = 240
        self.fade.Scale(1640, 1480)
        self.fade.color = { 0, 0, 0 }
        self.fade.alpha = 0

        self.shown = true
        self.maxHideTimer = -1
        self.hideTimer = -1
        self.anim = nil
    end

    -- Updates the background
    function self.Update()
		
		SetGlobal("facescale",scale)
				
		
		
        -- Move the purple square grids at different speeds if the background's active
        if self.isActive then
            for i = 1, #self do
                local bg = self[i]
                bg.Move(self.dir[i], -self.dir[i])
				bg.Scale(2,0.05+0.001*math.sin(Time.time*1 + math.pi))
				bg.color = {99/255, 1/255, 1/255}
				--bg.alpha = 1*math.sin(Time.time * 0.3)
                
				if bg.absx > bg["startX"] + 25 then
                    bg.absx = bg.absx - 25
					bg.alpha = bg.alpha + 4/40*Time.mult
				elseif bg.absx < bg["startX"] - 25 then
                    
					bg.absx = bg.absx + 25
                end
                if bg.absy > bg["startY"] + 525 then
                    
					bg.absy = bg.absy - 25
                elseif bg.absy < bg["startY"] - 25 then
                    bg.absy = bg.absy + 25
					bg.alpha = bg.alpha + 4/40*Time.mult
					end
            
				if GetGlobal("face") == 2 then
				bg.Scale(1,scale)
				scale = scale + 0.001
				--rgb = rgb + 1
				bg.color = {20+rgb/255, rgb/255, rgb/255}
				if scale > 0.5 then
				rgb = rgb + 1
				end
				if scale >= 1 then
					
					scale = 1
					bg.alpha = 1
				
				end
				end
			end
       

		
		






	   end

        -- Change the fade sprite's alpha when the background is fading in or out
        if self.anim and self.isFadeActive then
            local alpha = self.maxHideTimer == 0 and (self.anim == "show" and 0 or 0.5)
                                                 or  (self.anim == "show" and (self.hideTimer / self.maxHideTimer) * 0.5
                                                                          or  0.5 - self.hideTimer / self.maxHideTimer * 0.5)
            self.fade.alpha = alpha

            self.hideTimer = self.hideTimer - 1
            if self.hideTimer == -1 then
                self.shown = self.anim == "show"
                self.anim = nil
                return
            end
        end
    end

    -- Hides or shows the background
    function self.Display(show, timer)
        if self.isFadeActive then
            self.hideTimer = timer or 0
            self.maxHideTimer = timer or 0
            self.anim = show and "show" or "hide"
            self.shown = true
        end
    end

    return self
end