/*
================================================================================
Corona Sky Control - MaxScript
================================================================================
Version: 1.0.0
Description: Complete control panel for Corona Sky environment in 3ds Max
Author: Development Team
Created: 2024
================================================================================
*/

-- Store UI position for persistence
global coronaSkyControlPos = undefined

-- Main rollout definition
rollout coronaSkyControl "Corona Sky Control" width:320 height:500
(
	-- Header
	group "Corona Sky Settings" pos:[10,10] width:300 height:480
	(
		-- Sky Type
		dropdownddl ddl_skyType "Sky Type:" pos:[15,30] width:270 height:20 \
			items:#("Procedural", "HDRI", "Sun & Sky") align:#left
		checkbox chk_enable "Enable Corona Sky" pos:[15,60] width:150 height:20 \
			checked:true align:#left
		
		-- Sun Position Section
		group "Sun Position" pos:[15,85] width:270 height:120
		(
			label lbl_elevation "Elevation:" pos:[15,25] width:60 height:15
			slider sld_elevation "" pos:[80,25] width:150 height:15 \
				range:[0,90,45] type:#float
			label lbl_azimuth "Azimuth:" pos:[15,50] width:60 height:15
			slider sld_azimuth "" pos:[80,50] width:150 height:15 \
				range:[0,360,180] type:#float
			label lbl_intensity "Intensity:" pos:[15,75] width:60 height:15
			slider sld_intensity "" pos:[80,75] width:150 height:15 \
				range:[0.1,10,1] type:#float
			button btn_sunPosition "Set Sun Position" pos:[15,95] width:240 height:20
		)
		
		-- Atmosphere Settings
		group "Atmosphere" pos:[15,215] width:270 height:150
		(
			label lbl_turbidity "Turbidity:" pos:[15,25] width:60 height:15
			slider sld_turbidity "" pos:[80,25] width:150 height:15 \
				range:[1.0,10.0,3.0] type:#float
			label lbl_albedo "Albedo:" pos:[15,50] width:60 height:15
			slider sld_albedo "" pos:[80,50] width:150 height:15 \
				range:[0.0,1.0,0.1] type:#float
			label lbl_size "Sun Size:" pos:[15,75] width:60 height:15
			slider sld_size "" pos:[80,75] width:150 height:15 \
				range:[0.1,5.0,1.0] type:#float
			checkbox chk_ground "Include Ground" pos:[15,100] width:120 height:20 \
				checked:false
			colorpicker cp_ground "Ground Color:" pos:[140,100] width:100 height:20 \
				color:(color 128 128 128)
		)
		
		-- Presets Section
		group "Presets" pos:[15,375] width:270 height:95
		(
			dropdownddl ddl_presets "Preset:" pos:[15,25] width:180 height:20 \
				items:#("Clear Day", "Overcast", "Sunset", "Golden Hour", "Blue Hour", "Custom") align:#left
			button btn_applyPreset "Apply Preset" pos:[15,50] width:240 height:20
			button btn_reset "Reset to Default" pos:[15,72] width:115 height:20
			button btn_randomize "Randomize" pos:[140,72] width:115 height:20
		)
	)
	
	-- Event Handlers
	
	-- Sky type changed
	on ddl_skyType selected i do
	(
		coronaSky_setSkyType ddl_skyType.selected
	)
	
	-- Enable/disable sky
	on chk_enable changed state do
	(
		coronaSky_enable state
	)
	
	-- Sun position sliders
	on sld_elevation changed val do
	(
		coronaSky_setElevation val
	)
	
	on sld_azimuth changed val do
	(
		coronaSky_setAzimuth val
	)
	
	on sld_intensity changed val do
	(
		coronaSky_setIntensity val
	)
	
	-- Sun position button
	on btn_sunPosition pressed do
	(
		coronaSky_setSunPosition sld_elevation.value sld_azimuth.value sld_intensity.value
	)
	
	-- Atmosphere sliders
	on sld_turbidity changed val do
	(
		coronaSky_setTurbidity val
	)
	
	on sld_albedo changed val do
	(
		coronaSky_setAlbedo val
	)
	
	on sld_size changed val do
	(
		coronaSky_setSunSize val
	)
	
	-- Ground settings
	on chk_ground changed state do
	(
		coronaSky_includeGround state
	)
	
	on cp_ground changed col do
	(
		coronaSky_setGroundColor col
	)
	
	-- Presets
	on ddl_presets selected i do
	(
		-- Just update selection, actual apply happens on button press
	)
	
	on btn_applyPreset pressed do
	(
		coronaSky_applyPreset ddl_presets.selected
		coronaSky_updateUI()
	)
	
	on btn_reset pressed do
	(
		coronaSky_reset()
		coronaSky_updateUI()
	)
	
	on btn_randomize pressed do
	(
		coronaSky_randomize()
		coronaSky_updateUI()
	)
)

/*
================================================================================
Core Functions
================================================================================
*/

fn coronaSky_findOrCreate =
(
	-- Find existing Corona Sky or create new one
	local skyObj = for obj in objects where obj.name == "CoronaSky" collect obj
	if skyObj.count > 0 then
	(
		skyObj[1]
	)
	else
	(
		local newSky = CoronaSky()
		newSky.name = "CoronaSky"
		newSky.pos = [0,0,0]
		newSky
	)
)

fn coronaSky_setSkyType typeStr =
(
	local sky = coronaSky_findOrCreate()
	case typeStr of
	(
		"Procedural": sky.skyType = 0
		"HDRI": sky.skyType = 1
		"Sun & Sky": sky.skyType = 2
	)
)

fn coronaSky_enable state =
(
	local sky = coronaSky_findOrCreate()
	sky.isEnabled = state
)

fn coronaSky_setElevation val =
(
	local sky = coronaSky_findOrCreate()
	sky.elevation = val
)

fn coronaSky_setAzimuth val =
(
	local sky = coronaSky_findOrCreate()
	sky.azimuth = val
)

fn coronaSky_setIntensity val =
(
	local sky = coronaSky_findOrCreate()
	sky.sunIntensity = val
)

fn coronaSky_setSunPosition elevation azimuth intensity =
(
	local sky = coronaSky_findOrCreate()
	sky.elevation = elevation
	sky.azimuth = azimuth
	if intensity != undefined do sky.sunIntensity = intensity
)

fn coronaSky_setTurbidity val =
(
	local sky = coronaSky_findOrCreate()
	sky.turbidity = val
)

fn coronaSky_setAlbedo val =
(
	local sky = coronaSky_findOrCreate()
	sky.albedo = val
)

fn coronaSky_setSunSize val =
(
	local sky = coronaSky_findOrCreate()
	sky.sunSize = val
)

fn coronaSky_includeGround state =
(
	local sky = coronaSky_findOrCreate()
	sky.includeGround = state
)

fn coronaSky_setGroundColor col =
(
	local sky = coronaSky_findOrCreate()
	sky.groundColor = col
)

/*
================================================================================
Preset Functions
================================================================================
*/

fn coronaSky_applyPreset presetName =
(
	case presetName of
	(
		"Clear Day":
		(
			coronaSky_setTurbidity 2.0
			coronaSky_setAlbedo 0.1
			coronaSky_setSunSize 1.0
			coronaSky_setElevation 45
			coronaSky_setAzimuth 180
			coronaSky_setIntensity 1.0
			coronaSky_includeGround false
		)
		
		"Overcast":
		(
			coronaSky_setTurbidity 7.0
			coronaSky_setAlbedo 0.3
			coronaSky_setSunSize 2.0
			coronaSky_setElevation 30
			coronaSky_setAzimuth 180
			coronaSky_setIntensity 0.5
			coronaSky_includeGround true
		)
		
		"Sunset":
		(
			coronaSky_setTurbidity 4.0
			coronaSky_setAlbedo 0.2
			coronaSky_setSunSize 1.5
			coronaSky_setElevation 10
			coronaSky_setAzimuth 270
			coronaSky_setIntensity 0.8
			coronaSky_includeGround false
		)
		
		"Golden Hour":
		(
			coronaSky_setTurbidity 3.0
			coronaSky_setAlbedo 0.15
			coronaSky_setSunSize 1.2
			coronaSky_setElevation 5
			coronaSky_setAzimuth 0
			coronaSky_setIntensity 0.9
			coronaSky_includeGround false
		)
		
		"Blue Hour":
		(
			coronaSky_setTurbidity 2.5
			coronaSky_setAlbedo 0.1
			coronaSky_setSunSize 1.0
			coronaSky_setElevation -5
			coronaSky_setAzimuth 0
			coronaSky_setIntensity 0.3
			coronaSky_includeGround true
		)
		
		"Custom":
		(
			-- No changes for custom
		)
	)
)

fn coronaSky_reset =
(
	coronaSky_setTurbidity 3.0
	coronaSky_setAlbedo 0.1
	coronaSky_setSunSize 1.0
	coronaSky_setElevation 45
	coronaSky_setAzimuth 180
	coronaSky_setIntensity 1.0
	coronaSky_includeGround false
	coronaSky_setSkyType "Sun & Sky"
)

fn coronaSky_randomize =
(
	coronaSky_setTurbidity (random 1.0 8.0)
	coronaSky_setAlbedo (random 0.0 0.5)
	coronaSky_setSunSize (random 0.5 3.0)
	coronaSky_setElevation (random 0 90)
	coronaSky_setAzimuth (random 0 360)
	coronaSky_setIntensity (random 0.2 2.0)
	coronaSky_includeGround (random false true)
)

/*
================================================================================
UI Update Functions
================================================================================
*/

fn coronaSky_updateUI =
(
	-- Update slider values from current Corona Sky settings
	local sky = coronaSky_findOrCreate()
	
	coronaSkyControl.sld_elevation.value = sky.elevation
	coronaSkyControl.sld_azimuth.value = sky.azimuth
	coronaSkyControl.sld_intensity.value = sky.sunIntensity
	coronaSkyControl.sld_turbidity.value = sky.turbidity
	coronaSkyControl.sld_albedo.value = sky.albedo
	coronaSkyControl.sld_size.value = sky.sunSize
	coronaSkyControl.chk_enable.checked = sky.isEnabled
	coronaSkyControl.chk_ground.checked = sky.includeGround
	coronaSkyControl.cp_ground.color = sky.groundColor
)

/*
================================================================================
Main Dialog Creation
================================================================================
*/

fn coronaSky_showDialog =
(
	if coronaSkyControlPos != undefined do
	(
		-- Restore last position
	)
	
	createdialog coronaSkyControl \
		title:"Corona Sky Control" \
		modal:false \
		width:320 \
		height:500 \
		pos:coronaSkyControlPos
	
	coronaSky_updateUI()
)

fn coronaSky_hideDialog =
(
	destroydialog coronaSkyControl
)

-- Create keyboard shortcut: Alt+Ctrl+S to show/hide
on #keyboardEvent arg do
(
	if arg.key == #s and arg.control and arg.alt then
	(
		if rollout.isdialogopen coronaSkyControl then
			coronaSky_hideDialog()
		else
			coronaSky_showDialog()
	)
)

-- Menu creation
fn coronaSky_createMenu =
(
	local menuStr = "Corona Sky"
	if menuMan.findMenu menuStr == undefined then
	(
		local mainMenu = menuMan.getMainMenuBar()
		local newMenu = menuMan.createMenu menuStr
		local subItem = menuMan.createSubMenuItem menuStr newMenu
		
		local actionItem1 = menuMan.createActionItem "Show Control Panel" "Show Corona Sky Control Panel"
		actionItem1.setScript "#( \"coronaSky_showDialog()\" )"
		
		local actionItem2 = menuMan.createActionItem "Hide Control Panel" "Hide Corona Sky Control Panel"
		actionItem2.setScript "#( \"coronaSky_hideDialog()\" )"
		
		local actionItem3 = menuMan.createActionItem "Reset Settings" "Reset Corona Sky to Default"
		actionItem3.setScript "#( \"coronaSky_reset()\" )"
		
		local actionItem4 = menuMan.createActionItem "Apply Random" "Apply Random Sky Settings"
		actionItem4.setScript "#( \"coronaSky_randomize()\" )"
		
		newMenu.addItem actionItem1 -1
		newMenu.addItem actionItem2 -1
		newMenu.addItem actionItem3 -1
		newMenu.addItem actionItem4 -1
		
		mainMenu.addItem subItem -1
		menuMan.updateMenuBar()
	)
)

-- Auto-load script
coronaSky_createMenu()
coronaSky_showDialog()

/*
================================================================================
Usage Instructions:
================================================================================
1. Save this script as "CoronaSkyControl.ms"
2. Drag and drop into 3ds Max viewport or run via MAXScript Editor
3. Use the panel to control Corona Sky parameters
4. Access via Alt+Ctrl+S keyboard shortcut
5. Menu added under "Corona Sky" in main menu bar
================================================================================
*/
