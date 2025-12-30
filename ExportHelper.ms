/*
 * Export Helper for 3ds Max
 * Version: 1.0.0
 * Description: Batch export objects in various formats with customizable settings
 * Author: CTO.new
 * 
 * Features:
 * - Batch export selected objects
 * - Multiple format support (FBX, OBJ, STL)
 * - Automatic file naming schemes
 * - Export presets for common use cases
 * - Progress tracking
 */

macroScript ExportHelper
category:"Tools"
buttonText:"Export Helper"
tooltip:"Batch Export Objects"
(
	rollout exportHelperRollout "Export Helper" width:350 height:480
	(
		group "Export Settings"
		(
			dropdownlist ddlFormat "Format:" items:#("FBX", "OBJ", "STL", "3DS") width:300
			edittext txtOutputPath "Output Folder:" text:"" width:300
			button btnBrowse "Browse..." width:80 align:#right offset:[-10,0]
		)
		
		group "Naming Options"
		(
			radiobuttons rbNaming labels:#("Use Object Names", "Custom Prefix + Number", "Scene Name + Number") default:1
			edittext txtPrefix "Prefix:" text:"Export_" enabled:false
			checkbox chkLowercase "Convert to lowercase" checked:false
			checkbox chkReplaceSpaces "Replace spaces with underscores" checked:true
		)
		
		group "Export Options"
		(
			checkbox chkExportSelected "Export Selected Only" checked:true
			checkbox chkExportSeparate "Export Each Object Separately" checked:true
			checkbox chkResetXform "Reset XForm Before Export" checked:true
			checkbox chkCenterPivot "Center Pivot Before Export" checked:false
		)
		
		group "FBX Options" (
			checkbox chkFBXAnimation "Include Animation" checked:false enabled:true
			checkbox chkFBXMaterials "Include Materials" checked:true enabled:true
			checkbox chkFBXTextures "Embed Textures" checked:false enabled:true
			dropdownlist ddlFBXVersion "FBX Version:" items:#("FBX 2020", "FBX 2019", "FBX 2018", "FBX 2016") enabled:true
		)
		
		progressBar pbExport "Progress:" value:0 width:300
		label lblStatus "Ready" align:#left
		
		button btnExport "Export" width:120 height:30 align:#center
		
		-- Get objects to export
		fn getObjectsToExport exportSelectedOnly =
		(
			if exportSelectedOnly then
			(
				if selection.count == 0 then
				(
					messageBox "No objects selected."
					return #()
				)
				return selection as array
			)
			else
			(
				return geometry as array
			)
		)
		
		-- Generate filename for object
		fn generateFilename obj namingMode prefix sceneBaseName useLowercase replaceSpaces counter =
		(
			local filename = ""
			
			case namingMode of
			(
				1: filename = obj.name
				2: (
					local numStr = counter as string
					while numStr.count < 3 do
						numStr = "0" + numStr
					filename = prefix + numStr
				)
				3: (
					local numStr = counter as string
					while numStr.count < 3 do
						numStr = "0" + numStr
					filename = sceneBaseName + "_" + numStr
				)
			)
			
			if replaceSpaces then
				filename = substituteString filename " " "_"
			
			if useLowercase then
				filename = toLower filename
			
			return filename
		)
		
		-- Prepare object for export
		fn prepareObject obj resetXform centerPivot =
		(
			if resetXform then
			(
				resetXForm obj
				collapseStack obj
			)
			
			if centerPivot then
			(
				obj.pivot = obj.center
			)
		)
		
		-- Export single object
		fn exportObject obj filename format exportPath includeAnimation includeMaterials embedTextures =
		(
			local fullPath = exportPath + "\\" + filename
			
			select obj
			
			case format of
			(
				"FBX": (
					-- Configure FBX export settings
					FBXExporterSetParam "Animation" includeAnimation
					FBXExporterSetParam "Materials" includeMaterials
					FBXExporterSetParam "EmbedTextures" embedTextures
					FBXExporterSetParam "Triangulate" true
					FBXExporterSetParam "SmoothingGroups" true
					FBXExporterSetParam "PreserveInstances" false
					
					fullPath += ".fbx"
					exportFile fullPath #noPrompt selectedOnly:true using:FBXEXP
				)
				"OBJ": (
					fullPath += ".obj"
					exportFile fullPath #noPrompt selectedOnly:true
				)
				"STL": (
					fullPath += ".stl"
					exportFile fullPath #noPrompt selectedOnly:true
				)
				"3DS": (
					fullPath += ".3ds"
					exportFile fullPath #noPrompt selectedOnly:true
				)
			)
			
			return fullPath
		)
		
		-- Main export function
		fn performExport =
		(
			-- Validate settings
			if txtOutputPath.text == "" or not doesFileExist txtOutputPath.text then
			(
				messageBox "Please select a valid output folder."
				return false
			)
			
			local objectsToExport = getObjectsToExport chkExportSelected.checked
			
			if objectsToExport.count == 0 then
				return false
			
			-- Get scene base name
			local sceneBaseName = "Scene"
			if maxFileName != "" then
			(
				sceneBaseName = getFilenameFile maxFileName
			)
			
			-- Disable viewport updates for better performance
			local prevRedrawState = gw.setpos
			disableSceneRedraw()
			
			-- Export each object
			local exportCount = 0
			local counter = 1
			
			lblStatus.text = "Exporting..."
			
			for i = 1 to objectsToExport.count do
			(
				local obj = objectsToExport[i]
				
				-- Update progress
				pbExport.value = 100.0 * i / objectsToExport.count
				lblStatus.text = "Exporting: " + obj.name + " (" + i as string + "/" + objectsToExport.count as string + ")"
				windows.processPostedMessages()
				
				try
				(
					-- Prepare object
					if chkResetXform.checked or chkCenterPivot.checked then
					(
						prepareObject obj chkResetXform.checked chkCenterPivot.checked
					)
					
					-- Generate filename
					local filename = generateFilename obj rbNaming.state txtPrefix.text sceneBaseName \
						chkLowercase.checked chkReplaceSpaces.checked counter
					
					-- Export object
					if chkExportSeparate.checked then
					(
						exportObject obj filename ddlFormat.selected txtOutputPath.text \
							chkFBXAnimation.checked chkFBXMaterials.checked chkFBXTextures.checked
						exportCount += 1
					)
					
					counter += 1
				)
				catch
				(
					format "Error exporting object: %\n" obj.name
				)
			)
			
			-- Export all together if not exporting separately
			if not chkExportSeparate.checked then
			(
				select objectsToExport
				local filename = sceneBaseName + "_combined"
				exportObject objectsToExport[1] filename ddlFormat.selected txtOutputPath.text \
					chkFBXAnimation.checked chkFBXMaterials.checked chkFBXTextures.checked
				exportCount = 1
			)
			
			-- Re-enable viewport updates
			enableSceneRedraw()
			completeRedraw()
			
			pbExport.value = 100
			lblStatus.text = "Export Complete - " + exportCount as string + " files exported"
			
			messageBox ("Successfully exported " + exportCount as string + " files to:\n" + txtOutputPath.text) \
				title:"Export Complete"
			
			return true
		)
		
		-- Event Handlers
		on btnBrowse pressed do
		(
			local folder = getSavePath caption:"Select Output Folder" initialDir:txtOutputPath.text
			if folder != undefined then
				txtOutputPath.text = folder
		)
		
		on rbNaming changed state do
		(
			txtPrefix.enabled = (state == 2)
		)
		
		on ddlFormat selected sel do
		(
			local isFBX = (ddlFormat.selected == "FBX")
			chkFBXAnimation.enabled = isFBX
			chkFBXMaterials.enabled = isFBX
			chkFBXTextures.enabled = isFBX
			ddlFBXVersion.enabled = isFBX
		)
		
		on btnExport pressed do
		(
			performExport()
		)
		
		on exportHelperRollout open do
		(
			-- Set default output path to scene directory
			if maxFileName != "" then
			(
				txtOutputPath.text = getFilenamePath maxFileName
			)
			else
			(
				txtOutputPath.text = (sysInfo.tempdir)
			)
			
			lblStatus.text = "Ready - " + geometry.count as string + " objects in scene"
		)
	)
	
	-- Create and show the dialog
	createDialog exportHelperRollout
)
