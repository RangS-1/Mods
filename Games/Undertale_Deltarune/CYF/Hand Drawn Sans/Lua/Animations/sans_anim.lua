--For usage, check out the encounter Lua's EncounterStarting() and Update() functions.
-- First, we can create the torso, legs and head.
clmd = ""
sanslegs = CreateSprite("sans_leg")
sanstorso = CreateSprite("sans_torso")
sanshead = CreateSprite("sans_face0")

--We parent the torso to the legs, so when you move the legs, the torso moves too. 
--We do the same for attaching the head to the torso.

sanstorso.SetParent(sanslegs)
sanshead.SetParent(sanstorso)

--Now we adjust the height for the individual parts so they look more like a skeleton and less like a pile of bones.
sanslegs.y = 235
sanstorso.x = -3 --The torso's height is relative to the legs they're parented to.
sanshead.y = 15
--We set the torso's pivot point to halfway horizontally, and on the bottom vertically, 
--so we can rotate it around the bottom instead of the center.
sanstorso.SetPivot(0.5, 0)

--We set the torso's anchor point to the top center. Because the legs are pivoted on the bottom (so rescaling them only makes them move up),
--we want the torso to move along upwards with them.
sanstorso.SetAnchor(0.5, 1)
sanslegs.SetPivot(0.5, 0)
sanshead.SetPivot(0.5, 0)

sanslegs.Scale(2, 2)
sanshead.Scale(2, 2)
sanstorso.Scale(2, 2)

function Animate()
	FaceCheck()
	sanstorso.MoveTo(-2 + math.sin(Time.time * 4), math.sin(Time.time * 8))
end

function FaceCheck()
	local face = GetGlobal("facial_expression")
	if face == 1 then
		sanshead.Set("sans_face0"..clmd)
		SetGlobal("facial_expression", 999)-- �������� "999" ������������, ����� ������ �������� ����������, � �� ��������������� � ������ �����.
	elseif face == 2 then
		sanshead.Set("sans_face_badtime"..clmd)
		SetGlobal("facial_expression", 999)
	elseif face == 3 then
		sanshead.Set("sans_face_closeeye"..clmd)
		SetGlobal("facial_expression", 999)
	elseif face == 4 then
		sanshead.Set("sans_face_funny"..clmd)
		SetGlobal("facial_expression", 999)
	elseif face == 5 then
		sanshead.Set("sans_face_wink"..clmd)
		SetGlobal("facial_expression", 999)
	elseif face == 6 then
		sanshead.Set("sans_face_tired"..clmd)
		SetGlobal("facial_expression", 999)
	elseif face == 7 then
		sanshead.Set("sans_face_shock"..clmd)
		SetGlobal("facial_expression", 999)
	elseif face == 8 then
		sanshead.Set("sans_face_tiredfunny"..clmd)
		SetGlobal("facial_expression", 999)
	elseif face == 9 then
		sanshead.Set("sans_face_excited"..clmd)
		SetGlobal("facial_expression", 999)
	elseif face == 10 then
		sanshead.Set("sans_face_excitedbuttired"..clmd)
		SetGlobal("facial_expression", 999)
	elseif face == 11 then
		sanshead.MoveTo(0, 15)
		sanstorso.Set("sans_torso"..clmd)
		SetGlobal("facial_expression", 999)
	elseif face == 12 then
		sanshead.MoveTo(0, 2)
		sanstorso.Set("sans_torso_uh"..clmd)
		SetGlobal("facial_expression", 999)
	elseif face == 13 then
		sanshead.MoveTo(0, 2)
		sanstorso.Set("sans_torso_nuh"..clmd)
		SetGlobal("facial_expression", 999)
	elseif face == 14 then
		sanshead.Set("sans_face_badtimered"..clmd)
		SetGlobal("facial_expression", 999)	
		end
end