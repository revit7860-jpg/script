/*
 * Example: Batch Operations Using Scene Organizer
 * 
 * This file demonstrates how to use the Scene Organizer functions
 * programmatically without the UI dialog.
 */

-- Example 1: Batch Rename with Prefix and Sequential Numbers
fn exampleBatchRename =
(
	-- Select all geometry in the scene
	select geometry
	
	if selection.count > 0 then
	(
		local counter = 1
		for obj in selection do
		(
			local numStr = counter as string
			while numStr.count < 3 do
				numStr = "0" + numStr
			
			obj.name = uniqueName ("Object_" + numStr)
			counter += 1
		)
		
		format "Renamed % objects\n" selection.count
	)
	else
	(
		format "No objects selected\n"
	)
)

-- Example 2: Organize Objects into Layers by Type
fn exampleOrganizeByType =
(
	for obj in objects do
	(
		local layerName = classOf obj as string
		local layer = LayerManager.getLayerFromName layerName
		
		if layer == undefined then
		(
			layer = LayerManager.newLayerFromName layerName
			format "Created layer: %\n" layerName
		)
		
		layer.addNode obj
	)
	
	format "Organized % objects into type-based layers\n" objects.count
)

-- Example 3: Reset XForm on All Geometry
fn exampleResetXForm =
(
	undo "Reset XForm All" on
	(
		local count = 0
		for obj in geometry do
		(
			resetXForm obj
			collapseStack obj
			count += 1
		)
		
		format "Reset XForm on % objects\n" count
	)
)

-- Example 4: Clean Scene (Delete Empty Layers)
fn exampleCleanEmptyLayers =
(
	local deleted = 0
	
	for i = LayerManager.count to 0 by -1 do
	(
		local layer = LayerManager.getLayer i
		if layer != undefined and layer.nodes.count == 0 and layer.name != "0" then
		(
			format "Deleting empty layer: %\n" layer.name
			LayerManager.deleteLayerByName layer.name
			deleted += 1
		)
	)
	
	format "Deleted % empty layers\n" deleted
)

-- Example 5: Generate Scene Statistics
fn exampleSceneReport =
(
	format "\n=== Scene Report ===\n"
	format "Total Objects: %\n" objects.count
	format "Geometry Objects: %\n" geometry.count
	format "Lights: %\n" lights.count
	format "Cameras: %\n" cameras.count
	format "Helpers: %\n" helpers.count
	
	local pc = polycount objects
	format "Total Faces: %\n" pc.faces
	format "Total Vertices: %\n" pc.verts
	
	format "Materials: %\n" sceneMaterials.count
	format "Layers: %\n" LayerManager.count
	format "===================\n\n"
)

-- Example 6: Batch Rename Based on Material
fn exampleRenameByMaterial =
(
	local renamed = 0
	
	for obj in geometry where obj.material != undefined do
	(
		local matName = obj.material.name
		obj.name = uniqueName (matName + "_geo")
		renamed += 1
	)
	
	format "Renamed % objects based on their materials\n" renamed
)

-- Example 7: Reset Pivots to Object Centers
fn exampleResetPivots =
(
	undo "Reset Pivots" on
	(
		for obj in selection do
		(
			obj.pivot = obj.center
		)
		
		format "Reset pivots for % objects\n" selection.count
	)
)

-- Example 8: Create Layers for Different Object Categories
fn exampleCreateCategoryLayers =
(
	-- Define categories
	local categories = #(
		#("Props", #(Box, Sphere, Cylinder, Teapot)),
		#("Lights", #(Omnilight, TargetSpot, Directionallight)),
		#("Cameras", #(TargetCamera, FreeCamera))
	)
	
	for category in categories do
	(
		local layerName = category[1]
		local types = category[2]
		
		-- Create layer if it doesn't exist
		local layer = LayerManager.getLayerFromName layerName
		if layer == undefined then
		(
			layer = LayerManager.newLayerFromName layerName
			format "Created layer: %\n" layerName
		)
		
		-- Add matching objects to layer
		for obj in objects do
		(
			if findItem types (classOf obj) > 0 then
			(
				layer.addNode obj
			)
		)
	)
	
	format "Created category-based layers\n"
)

-- Example 9: Batch Set Object Colors
fn exampleSetObjectColors =
(
	local colors = #(red, green, blue, yellow, cyan, magenta)
	local colorIndex = 1
	
	for obj in selection do
	(
		obj.wireColor = colors[colorIndex]
		colorIndex += 1
		if colorIndex > colors.count then colorIndex = 1
	)
	
	format "Set colors for % objects\n" selection.count
)

-- Example 10: Find and Report Large Objects
fn exampleFindLargeObjects threshold:10000 =
(
	format "\n=== Objects with High Poly Count (>%) ===\n" threshold
	
	local largeObjects = #()
	
	for obj in geometry do
	(
		local pc = polycount obj
		if pc.faces > threshold then
		(
			append largeObjects #(obj.name, pc.faces)
			format "% - % faces\n" obj.name pc.faces
		)
	)
	
	if largeObjects.count == 0 then
		format "No objects exceed the threshold\n"
	
	format "=====================================\n\n"
)

/*
 * Uncomment the functions below to run them:
 */

-- exampleBatchRename()
-- exampleOrganizeByType()
-- exampleResetXForm()
-- exampleCleanEmptyLayers()
-- exampleSceneReport()
-- exampleRenameByMaterial()
-- exampleResetPivots()
-- exampleCreateCategoryLayers()
-- exampleSetObjectColors()
-- exampleFindLargeObjects threshold:5000

format "\nExample script loaded. Uncomment functions to run them.\n"
