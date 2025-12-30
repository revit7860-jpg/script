/*
 * Scene Organizer for 3ds Max
 * Version: 1.0.0
 * Description: Batch operations and scene management utility for 3ds Max
 * Author: CTO.new
 * 
 * Features:
 * - Batch rename objects with various naming schemes
 * - Organize objects into layers by type
 * - Reset transformations on selected objects
 * - Generate scene reports
 * - Clean up scene (delete empty layers, unused materials, etc.)
 */

macroScript SceneOrganizer
category:"Tools"
buttonText:"Scene Organizer"
tooltip:"Scene Organization and Batch Operations"
(
	rollout sceneOrganizerRollout "Scene Organizer" width:300 height:500
	(
		group "Batch Rename"
		(
			edittext txtPrefix "Prefix:" text:"" align:#left
			edittext txtSuffix "Suffix:" text:"" align:#left
			checkbox chkAddNumbers "Add Sequential Numbers" checked:true
			spinner spnStartNum "Start Number:" range:[0,9999,1] type:#integer
			button btnRename "Rename Selected" width:140 align:#center
		)
		
		group "Layer Organization"
		(
			checkbox chkByType "Organize by Object Type" checked:true
			checkbox chkByMaterial "Organize by Material" checked:false
			button btnOrganizeLayers "Create Layers" width:140 align:#center
		)
		
		group "Transform Operations"
		(
			button btnResetXform "Reset XForm" width:140 align:#center
			button btnResetPivot "Reset Pivot to Center" width:140 align:#center
			button btnFreezeTransform "Freeze Transform" width:140 align:#center
		)
		
		group "Scene Cleanup"
		(
			checkbox chkDeleteEmptyLayers "Delete Empty Layers" checked:true
			checkbox chkDeleteUnusedMats "Delete Unused Materials" checked:true
			button btnCleanup "Clean Scene" width:140 align:#center
		)
		
		group "Scene Report"
		(
			button btnGenerateReport "Generate Report" width:140 align:#center
			edittext txtReport "" height:150 readOnly:true
		)
		
		-- Batch Rename Function
		fn batchRename prefix suffix addNumbers startNum =
		(
			if selection.count == 0 then
			(
				messageBox "Please select objects to rename."
				return false
			)
			
			undo "Batch Rename" on
			(
				local counter = startNum
				for obj in selection do
				(
					local newName = ""
					
					if prefix != "" then
						newName += prefix
					
					if addNumbers then
					(
						local numStr = counter as string
						while numStr.count < 3 do
							numStr = "0" + numStr
						newName += numStr
					)
					else
					(
						newName += obj.name
					)
					
					if suffix != "" then
						newName += suffix
					
					obj.name = uniqueName newName
					counter += 1
				)
			)
			
			format "Renamed % objects.\n" selection.count
			return true
		)
		
		-- Layer Organization by Type
		fn organizeByType =
		(
			undo "Organize Layers by Type" on
			(
				for obj in objects do
				(
					local layerName = classOf obj as string
					local layer = LayerManager.getLayerFromName layerName
					
					if layer == undefined then
					(
						layer = LayerManager.newLayerFromName layerName
					)
					
					layer.addNode obj
				)
			)
			
			format "Organized % objects into layers by type.\n" objects.count
		)
		
		-- Layer Organization by Material
		fn organizeByMaterial =
		(
			undo "Organize Layers by Material" on
			(
				for obj in objects where obj.material != undefined do
				(
					local layerName = "Mat_" + obj.material.name
					local layer = LayerManager.getLayerFromName layerName
					
					if layer == undefined then
					(
						layer = LayerManager.newLayerFromName layerName
					)
					
					layer.addNode obj
				)
			)
			
			format "Organized objects into layers by material.\n"
		)
		
		-- Reset XForm
		fn resetXForm =
		(
			if selection.count == 0 then
			(
				messageBox "Please select objects."
				return false
			)
			
			undo "Reset XForm" on
			(
				for obj in selection do
				(
					resetXForm obj
					collapseStack obj
				)
			)
			
			format "Reset XForm for % objects.\n" selection.count
			return true
		)
		
		-- Reset Pivot to Center
		fn resetPivotToCenter =
		(
			if selection.count == 0 then
			(
				messageBox "Please select objects."
				return false
			)
			
			undo "Reset Pivot" on
			(
				for obj in selection do
				(
					obj.pivot = obj.center
				)
			)
			
			format "Reset pivot for % objects.\n" selection.count
			return true
		)
		
		-- Freeze Transform
		fn freezeTransform =
		(
			if selection.count == 0 then
			(
				messageBox "Please select objects."
				return false
			)
			
			undo "Freeze Transform" on
			(
				for obj in selection do
				(
					obj.transform = matrix3 1
				)
			)
			
			format "Froze transform for % objects.\n" selection.count
			return true
		)
		
		-- Clean Scene
		fn cleanScene deleteEmptyLayers deleteUnusedMats =
		(
			local report = ""
			local layersDeleted = 0
			local matsDeleted = 0
			
			undo "Clean Scene" on
			(
				-- Delete empty layers
				if deleteEmptyLayers then
				(
					for i = LayerManager.count to 0 by -1 do
					(
						local layer = LayerManager.getLayer i
						if layer != undefined and layer.nodes.count == 0 and layer.name != "0" then
						(
							LayerManager.deleteLayerByName layer.name
							layersDeleted += 1
						)
					)
				)
				
				-- Delete unused materials
				if deleteUnusedMats then
				(
					deleteUnusedMaterials()
					matsDeleted = 1  -- Can't count exactly how many were deleted
				)
			)
			
			report = "Cleanup Complete:\n"
			if deleteEmptyLayers then
				report += "- Deleted " + layersDeleted as string + " empty layers\n"
			if deleteUnusedMats then
				report += "- Deleted unused materials\n"
			
			messageBox report title:"Cleanup Complete"
		)
		
		-- Generate Scene Report
		fn generateReport =
		(
			local report = "Scene Report\n"
			report += "============\n\n"
			
			-- Object count
			report += "Total Objects: " + objects.count as string + "\n"
			
			-- Selected objects
			report += "Selected Objects: " + selection.count as string + "\n\n"
			
			-- Object types
			report += "Object Types:\n"
			local typeDict = #()
			for obj in objects do
			(
				local objType = classOf obj as string
				local found = false
				for i = 1 to typeDict.count do
				(
					if typeDict[i][1] == objType then
					(
						typeDict[i][2] += 1
						found = true
						exit
					)
				)
				if not found then
					append typeDict #(objType, 1)
			)
			
			for item in typeDict do
				report += "  " + item[1] + ": " + item[2] as string + "\n"
			
			report += "\n"
			
			-- Material count
			report += "Materials in Scene: " + sceneMaterials.count as string + "\n"
			
			-- Layer count
			report += "Layers: " + LayerManager.count as string + "\n\n"
			
			-- Scene statistics
			report += "Scene Statistics:\n"
			report += "  Polygons: " + (polycount objects).faces as string + "\n"
			report += "  Vertices: " + (polycount objects).verts as string + "\n"
			
			return report
		)
		
		-- Event Handlers
		on btnRename pressed do
		(
			batchRename txtPrefix.text txtSuffix.text chkAddNumbers.checked spnStartNum.value
		)
		
		on btnOrganizeLayers pressed do
		(
			if chkByType.checked then
				organizeByType()
			
			if chkByMaterial.checked then
				organizeByMaterial()
		)
		
		on btnResetXform pressed do
		(
			resetXForm()
		)
		
		on btnResetPivot pressed do
		(
			resetPivotToCenter()
		)
		
		on btnFreezeTransform pressed do
		(
			freezeTransform()
		)
		
		on btnCleanup pressed do
		(
			cleanScene chkDeleteEmptyLayers.checked chkDeleteUnusedMats.checked
		)
		
		on btnGenerateReport pressed do
		(
			txtReport.text = generateReport()
		)
	)
	
	-- Create and show the dialog
	createDialog sceneOrganizerRollout
)
