/*
 * Material Library Manager for 3ds Max
 * Version: 1.0.0
 * Description: Export, import, and manage material libraries
 * Author: CTO.new
 * 
 * Features:
 * - Export selected materials to library file
 * - Import materials from library file
 * - Batch assign materials to objects
 * - List all materials in scene with usage count
 * - Replace materials across multiple objects
 */

macroScript MaterialLibraryManager
category:"Tools"
buttonText:"Material Library"
tooltip:"Material Library Manager"
(
	rollout materialLibRollout "Material Library Manager" width:320 height:450
	(
		group "Material Export"
		(
			button btnExportSelected "Export Selected Materials" width:180 align:#center
			button btnExportAll "Export All Scene Materials" width:180 align:#center
		)
		
		group "Material Import"
		(
			button btnImport "Import Material Library" width:180 align:#center
			checkbox chkReplace "Replace Existing Materials" checked:false
		)
		
		group "Material List"
		(
			listbox lstMaterials "Scene Materials:" height:10
			label lblUsageCount "Selected Material Usage: 0 objects" align:#left
			button btnRefreshList "Refresh List" width:180 align:#center
		)
		
		group "Material Assignment"
		(
			dropdownlist ddlMaterials "Assign Material:" items:#() width:280
			button btnAssignToSelected "Assign to Selected Objects" width:180 align:#center
		)
		
		group "Material Operations"
		(
			button btnRemoveUnused "Remove Unused Materials" width:180 align:#center
			button btnReplaceMaterial "Replace Material..." width:180 align:#center
		)
		
		-- Get all materials in scene
		fn getAllMaterials =
		(
			local matArray = #()
			
			for mat in sceneMaterials do
			(
				append matArray mat
			)
			
			return matArray
		)
		
		-- Count how many objects use a material
		fn countMaterialUsage mat =
		(
			local count = 0
			
			for obj in objects where obj.material != undefined do
			(
				if obj.material == mat then
					count += 1
				else if classOf obj.material == MultiMaterial then
				(
					for i = 1 to obj.material.numsubs do
					(
						if obj.material[i] == mat then
						(
							count += 1
							exit
						)
					)
				)
			)
			
			return count
		)
		
		-- Update material list
		fn updateMaterialList =
		(
			local mats = getAllMaterials()
			local matNames = #()
			
			for mat in mats do
			(
				local usage = countMaterialUsage mat
				append matNames (mat.name + " (" + usage as string + " objects)")
			)
			
			lstMaterials.items = matNames
			ddlMaterials.items = for mat in mats collect mat.name
		)
		
		-- Export materials to file
		fn exportMaterials mats filename =
		(
			if mats.count == 0 then
			(
				messageBox "No materials to export."
				return false
			)
			
			local matLib = materialLibrary filename
			
			for mat in mats do
			(
				matLib.add mat
			)
			
			matLib.save filename
			matLib.close()
			
			format "Exported % materials to %\n" mats.count filename
			messageBox ("Successfully exported " + mats.count as string + " materials.") title:"Export Complete"
			return true
		)
		
		-- Import materials from file
		fn importMaterials filename replaceExisting =
		(
			if not (doesFileExist filename) then
			(
				messageBox "File not found."
				return false
			)
			
			local matLib = loadTempMaterialLibrary filename
			
			if matLib == undefined then
			(
				messageBox "Failed to load material library."
				return false
			)
			
			local imported = 0
			
			for i = 1 to matLib.count do
			(
				local mat = matLib[i]
				
				if replaceExisting then
				(
					-- Find and replace existing material with same name
					local existingMat = undefined
					for sceneMat in sceneMaterials where sceneMat.name == mat.name do
					(
						existingMat = sceneMat
						exit
					)
					
					if existingMat != undefined then
					(
						replaceInstances existingMat mat
					)
				)
				
				imported += 1
			)
			
			format "Imported % materials from %\n" imported filename
			messageBox ("Successfully imported " + imported as string + " materials.") title:"Import Complete"
			
			updateMaterialList()
			return true
		)
		
		-- Assign material to selected objects
		fn assignMaterialToSelected mat =
		(
			if selection.count == 0 then
			(
				messageBox "Please select objects."
				return false
			)
			
			undo "Assign Material" on
			(
				for obj in selection do
				(
					obj.material = mat
				)
			)
			
			format "Assigned material '%' to % objects\n" mat.name selection.count
			messageBox ("Material assigned to " + selection.count as string + " objects.") title:"Assignment Complete"
			return true
		)
		
		-- Remove unused materials
		fn removeUnusedMaterials =
		(
			local beforeCount = sceneMaterials.count
			deleteUnusedMaterials()
			local afterCount = sceneMaterials.count
			local removed = beforeCount - afterCount
			
			format "Removed % unused materials\n" removed
			messageBox ("Removed " + removed as string + " unused materials.") title:"Cleanup Complete"
			
			updateMaterialList()
		)
		
		-- Replace material
		fn replaceMaterial oldMat newMat =
		(
			if oldMat == undefined or newMat == undefined then
			(
				messageBox "Invalid materials selected."
				return false
			)
			
			local count = 0
			
			undo "Replace Material" on
			(
				for obj in objects where obj.material == oldMat do
				(
					obj.material = newMat
					count += 1
				)
			)
			
			format "Replaced material on % objects\n" count
			messageBox ("Replaced material on " + count as string + " objects.") title:"Replace Complete"
			
			updateMaterialList()
			return true
		)
		
		-- Event Handlers
		on btnExportSelected pressed do
		(
			if sceneMaterials.count == 0 then
			(
				messageBox "No materials in scene."
				return()
			)
			
			local filename = getSaveFileName caption:"Export Material Library" \
				types:"Material Library (*.mat)|*.mat|All Files (*.*)|*.*"
			
			if filename != undefined then
			(
				local selectedMats = #()
				
				-- Get materials from selected objects
				for obj in selection where obj.material != undefined do
				(
					if findItem selectedMats obj.material == 0 then
						append selectedMats obj.material
				)
				
				if selectedMats.count == 0 then
				(
					messageBox "No materials on selected objects."
				)
				else
				(
					exportMaterials selectedMats filename
				)
			)
		)
		
		on btnExportAll pressed do
		(
			if sceneMaterials.count == 0 then
			(
				messageBox "No materials in scene."
				return()
			)
			
			local filename = getSaveFileName caption:"Export Material Library" \
				types:"Material Library (*.mat)|*.mat|All Files (*.*)|*.*"
			
			if filename != undefined then
			(
				local allMats = getAllMaterials()
				exportMaterials allMats filename
			)
		)
		
		on btnImport pressed do
		(
			local filename = getOpenFileName caption:"Import Material Library" \
				types:"Material Library (*.mat)|*.mat|All Files (*.*)|*.*"
			
			if filename != undefined then
			(
				importMaterials filename chkReplace.checked
			)
		)
		
		on btnRefreshList pressed do
		(
			updateMaterialList()
		)
		
		on lstMaterials selected sel do
		(
			if sel > 0 and sel <= sceneMaterials.count then
			(
				local mat = sceneMaterials[sel]
				local usage = countMaterialUsage mat
				lblUsageCount.text = "Selected Material Usage: " + usage as string + " objects"
			)
		)
		
		on btnAssignToSelected pressed do
		(
			if ddlMaterials.selection > 0 and ddlMaterials.selection <= sceneMaterials.count then
			(
				local mat = sceneMaterials[ddlMaterials.selection]
				assignMaterialToSelected mat
				updateMaterialList()
			)
			else
			(
				messageBox "Please select a material from the dropdown."
			)
		)
		
		on btnRemoveUnused pressed do
		(
			removeUnusedMaterials()
		)
		
		on btnReplaceMaterial pressed do
		(
			if lstMaterials.selection > 0 and lstMaterials.selection <= sceneMaterials.count then
			(
				local oldMat = sceneMaterials[lstMaterials.selection]
				
				-- Create a dialog to select replacement material
				local replaceMats = for mat in sceneMaterials where mat != oldMat collect mat.name
				
				if replaceMats.count == 0 then
				(
					messageBox "No other materials available."
					return()
				)
				
				rollout replaceRollout "Select Replacement Material"
				(
					local selectedMat
					dropdownlist ddlReplace "Replace With:" items:replaceMats
					button btnOk "Replace" width:80
					button btnCancel "Cancel" width:80
					
					on btnOk pressed do
					(
						selectedMat = ddlReplace.selection
						destroyDialog replaceRollout
					)
					
					on btnCancel pressed do
					(
						destroyDialog replaceRollout
					)
				)
				
				local result = createDialog replaceRollout modal:true
				
				if result != undefined then
				(
					local newMat = sceneMaterials[result]
					replaceMaterial oldMat newMat
				)
			)
			else
			(
				messageBox "Please select a material from the list."
			)
		)
		
		on materialLibRollout open do
		(
			updateMaterialList()
		)
	)
	
	-- Create and show the dialog
	createDialog materialLibRollout
)
