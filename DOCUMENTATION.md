# 3ds Max Scripts - Complete Documentation

This repository contains a suite of professional-grade MaxScript utilities designed to streamline common 3D workflows in Autodesk 3ds Max.

## Table of Contents

1. [Overview](#overview)
2. [Installation](#installation)
3. [Scripts Included](#scripts-included)
4. [Quick Start Guide](#quick-start-guide)
5. [Script Details](#script-details)
6. [Examples](#examples)
7. [Best Practices](#best-practices)
8. [Troubleshooting](#troubleshooting)
9. [API Reference](#api-reference)

## Overview

This collection includes three main utility scripts:

- **Scene Organizer**: Batch operations, layer management, and scene cleanup
- **Material Library Manager**: Material import/export and management
- **Export Helper**: Batch export objects in multiple formats

All scripts feature:
- Clean, intuitive user interfaces
- Full undo support
- Error handling
- Progress tracking
- Extensive documentation

## Installation

### Quick Installation

1. Download all `.ms` files from the repository
2. Drag and drop them into your 3ds Max viewport
3. The tools will launch immediately

### Permanent Installation

To add scripts to your toolbar:

1. Go to **Customize > Customize User Interface**
2. Select the **Toolbars** tab
3. Category: **Tools**
4. Find the script names in the list
5. Drag them to your desired toolbar

### Startup Installation

To load scripts automatically when 3ds Max starts:

1. Copy `.ms` files to:
   ```
   C:\Users\[Username]\AppData\Local\Autodesk\3dsMax\[Version]\ENU\scripts\Startup\
   ```
2. Restart 3ds Max

### Menu Installation

To add scripts to a menu:

1. Go to **Customize > Customize User Interface**
2. Select the **Menus** tab
3. Choose which menu to customize
4. Category: **Tools**
5. Drag scripts to desired menu location

## Scripts Included

### 1. SceneOrganizer.ms

A comprehensive scene management tool for batch operations.

**Key Features:**
- Batch rename with prefix, suffix, and numbering
- Organize objects into layers by type or material
- Transform operations (Reset XForm, Reset Pivot, Freeze)
- Scene cleanup (remove empty layers, unused materials)
- Generate detailed scene reports

**Use Cases:**
- Preparing scenes for export
- Organizing large, complex scenes
- Standardizing naming conventions
- Cleaning up inherited or messy scenes

### 2. MaterialLibraryManager.ms

Material management and library system.

**Key Features:**
- Export materials to reusable library files (.mat)
- Import materials from library files
- View material usage statistics
- Batch assign materials to objects
- Replace materials across the scene
- Remove unused materials

**Use Cases:**
- Creating material libraries for projects
- Sharing materials between scenes
- Standardizing materials across assets
- Optimizing scene material count

### 3. ExportHelper.ms

Batch export utility for multiple formats.

**Key Features:**
- Export objects in FBX, OBJ, STL, 3DS formats
- Batch export with automatic naming
- Per-object or combined exports
- Automatic XForm reset and pivot centering
- FBX-specific options (animation, materials, textures)
- Progress tracking

**Use Cases:**
- Preparing assets for game engines
- Batch exporting props or assets
- Creating asset libraries
- Export pipelines for production

## Quick Start Guide

### Scene Organizer

**Basic Workflow:**

1. Open your scene in 3ds Max
2. Run `SceneOrganizer.ms`
3. For batch rename:
   - Select objects
   - Enter prefix/suffix
   - Enable numbering
   - Click "Rename Selected"
4. For layer organization:
   - Check "Organize by Object Type"
   - Click "Create Layers"
5. For scene cleanup:
   - Enable cleanup options
   - Click "Clean Scene"

### Material Library Manager

**Export Materials:**

1. Run `MaterialLibraryManager.ms`
2. Select objects with materials you want to export
3. Click "Export Selected Materials"
4. Choose save location
5. Materials saved as `.mat` file

**Import Materials:**

1. Click "Import Material Library"
2. Select `.mat` file
3. Materials added to scene
4. Assign to objects as needed

### Export Helper

**Batch Export:**

1. Run `ExportHelper.ms`
2. Select format (FBX, OBJ, etc.)
3. Click "Browse" to set output folder
4. Choose naming scheme
5. Enable export options (Reset XForm, etc.)
6. Click "Export"
7. Monitor progress bar

## Script Details

### Scene Organizer Functions

#### Batch Rename

```maxscript
prefix: String - Text to add before object name
suffix: String - Text to add after object name
addNumbers: Boolean - Add sequential numbers (001, 002, etc.)
startNum: Integer - Starting number for sequence
```

**Example Results:**
- Input: "Box01" with prefix "Prop_" and suffix "_LOD0"
- Output: "Prop_001_LOD0"

#### Layer Organization

**By Type:**
- Creates layers named by object class (Box, Sphere, Camera, etc.)
- Automatically assigns objects to appropriate layers

**By Material:**
- Creates layers named "Mat_[MaterialName]"
- Groups objects using the same material

#### Transform Operations

**Reset XForm:**
- Resets object transformations
- Collapses modifier stack
- Essential before export

**Reset Pivot:**
- Moves pivot to object center
- Maintains object position

**Freeze Transform:**
- Resets transform values to identity
- Position: [0,0,0]
- Rotation: [0,0,0]
- Scale: [1,1,1]

#### Scene Cleanup

**Empty Layers:**
- Finds layers with no objects
- Deletes automatically
- Preserves layer "0" (default layer)

**Unused Materials:**
- Uses Max's built-in cleanup
- Removes materials not assigned to any object
- Reduces scene file size

#### Scene Report

Generates report containing:
- Total object count
- Selected object count
- Object count by type
- Material count
- Layer count
- Total polygon/vertex count

### Material Library Manager Functions

#### Export Options

**Export Selected Materials:**
- Exports materials from selected objects only
- Useful for specific material sets

**Export All Scene Materials:**
- Exports entire material library
- Good for scene templates

#### Import Options

**Normal Import:**
- Adds materials to scene
- Keeps existing materials intact

**Replace Existing:**
- Overwrites materials with matching names
- Updates all objects using those materials

#### Material Assignment

- Select material from dropdown
- Assigns to all selected objects
- Updates scene immediately

#### Material Replacement

- Select material to replace
- Choose replacement from list
- Updates all objects using old material

### Export Helper Options

#### Format Support

**FBX:**
- Industry standard
- Supports animation, materials, textures
- Best for game engines and DCC tools

**OBJ:**
- Simple geometry format
- Wide compatibility
- No animation support

**STL:**
- 3D printing format
- Geometry only
- No materials or textures

**3DS:**
- Legacy 3ds Max format
- Good compatibility
- Limited features

#### Naming Schemes

**Use Object Names:**
- Preserves original names
- Good for maintaining references

**Custom Prefix + Number:**
- "Prefix_001", "Prefix_002", etc.
- Best for asset libraries

**Scene Name + Number:**
- "SceneName_001", "SceneName_002", etc.
- Maintains scene context

#### Export Options

**Export Selected Only:**
- Only exports selected objects
- Faster for specific assets

**Export Each Object Separately:**
- Creates one file per object
- Best for asset libraries

**Reset XForm Before Export:**
- Cleans transformations
- Recommended for game engines

**Center Pivot Before Export:**
- Ensures predictable pivot location
- Good for modular assets

#### FBX Specific Options

**Include Animation:**
- Exports animation data
- Time range based on timeline

**Include Materials:**
- Exports material definitions
- Shader settings may not transfer

**Embed Textures:**
- Includes texture files in FBX
- Larger file size but self-contained

**FBX Version:**
- Choose target application version
- Newer = more features
- Older = wider compatibility

## Examples

### Example 1: Prepare Scene for Export

```maxscript
-- Step 1: Organize scene
-- Run SceneOrganizer.ms
-- Click "Organize by Object Type"

-- Step 2: Clean up
-- Enable "Delete Empty Layers"
-- Enable "Delete Unused Materials"
-- Click "Clean Scene"

-- Step 3: Reset transforms
-- Select all geometry
-- Click "Reset XForm"

-- Step 4: Export
-- Run ExportHelper.ms
-- Choose FBX format
-- Enable "Reset XForm Before Export"
-- Click "Export"
```

### Example 2: Create Material Library

```maxscript
-- Step 1: Set up materials on objects
-- Assign materials to sample objects

-- Step 2: Export materials
-- Run MaterialLibraryManager.ms
-- Select objects with materials
-- Click "Export Selected Materials"
-- Save as "ProjectMaterials.mat"

-- Step 3: Use in new scene
-- Open new scene
-- Run MaterialLibraryManager.ms
-- Click "Import Material Library"
-- Select "ProjectMaterials.mat"
-- Assign materials to new objects
```

### Example 3: Batch Rename and Export Props

```maxscript
-- Step 1: Rename all props
-- Select all prop objects
-- Run SceneOrganizer.ms
-- Prefix: "Prop_"
-- Suffix: "_High"
-- Enable numbering
-- Click "Rename Selected"

-- Step 2: Export each prop
-- Run ExportHelper.ms
-- Format: FBX
-- Naming: "Use Object Names"
-- Enable "Export Each Object Separately"
-- Enable "Reset XForm Before Export"
-- Click "Export"
```

## Best Practices

### General

1. **Always Save Before Running Scripts**
   - Create backups of important scenes
   - Use version control if possible

2. **Test on Simple Scenes First**
   - Verify script behavior
   - Understand results before production use

3. **Use Undo**
   - All operations support undo (Ctrl+Z)
   - Don't be afraid to experiment

### Scene Organization

1. **Establish Naming Conventions Early**
   - Consistent prefixes and suffixes
   - Use numbers for sequences
   - Lowercase for consistency

2. **Organize by Type First, Material Second**
   - Type-based organization is more stable
   - Material-based good for material-specific work

3. **Regular Cleanup**
   - Remove unused materials weekly
   - Delete empty layers
   - Keep scene lean

### Material Management

1. **Create Material Libraries by Project**
   - One library per project or asset type
   - Share libraries across team
   - Version control material files

2. **Use Descriptive Material Names**
   - "Wood_Oak_Polished" better than "Material01"
   - Include properties in name
   - Consistent naming scheme

### Export Workflow

1. **Always Reset XForm Before Export**
   - Essential for game engines
   - Prevents unexpected behavior
   - Collapses modifier stack

2. **Export Settings Per Target**
   - Game engines: FBX with no animation
   - Animation: FBX with animation
   - 3D printing: STL

3. **Verify Export Results**
   - Import into target application
   - Check scale, rotation, materials
   - Test in actual use case

## Troubleshooting

### Common Issues

**Script doesn't appear after running**
- Check Listener window for errors
- Verify file extension is `.ms`
- Check MAXScript syntax

**"Please select objects" error**
- Some operations require selection
- Select appropriate objects first
- Check selection type (geometry, lights, etc.)

**Export fails**
- Verify output path exists
- Check write permissions
- Ensure valid object selection
- Check object names (no invalid characters)

**Materials not exporting**
- Verify materials are assigned to objects
- Check material type compatibility
- Some procedural materials may not export

**Layer organization creates too many layers**
- Expected with many object types
- Manually merge layers if needed
- Use material-based organization for fewer layers

### Performance Tips

1. **Disable Viewport During Batch Operations**
   - Scripts automatically disable redraw
   - Don't rotate view during operations
   - Wait for completion

2. **Work on Selections for Large Scenes**
   - Select subset of objects
   - Process in batches
   - Monitor system resources

3. **Close Unnecessary Dialogs**
   - Material Editor can slow operations
   - Close other scripts
   - Save scene before major operations

## API Reference

### Scene Organizer Functions

```maxscript
-- Batch rename function
fn batchRename prefix:"String" suffix:"String" addNumbers:Boolean startNum:Integer
-- Returns: Boolean (success)

-- Organize by type
fn organizeByType
-- Returns: Void

-- Organize by material  
fn organizeByMaterial
-- Returns: Void

-- Reset XForm
fn resetXForm
-- Returns: Boolean (success)

-- Reset pivot
fn resetPivotToCenter
-- Returns: Boolean (success)

-- Clean scene
fn cleanScene deleteEmptyLayers:Boolean deleteUnusedMats:Boolean
-- Returns: Void

-- Generate report
fn generateReport
-- Returns: String (report text)
```

### Material Library Manager Functions

```maxscript
-- Export materials
fn exportMaterials mats:Array filename:String
-- Returns: Boolean (success)

-- Import materials
fn importMaterials filename:String replaceExisting:Boolean
-- Returns: Boolean (success)

-- Count usage
fn countMaterialUsage mat:Material
-- Returns: Integer (object count)

-- Assign material
fn assignMaterialToSelected mat:Material
-- Returns: Boolean (success)

-- Replace material
fn replaceMaterial oldMat:Material newMat:Material
-- Returns: Boolean (success)
```

### Export Helper Functions

```maxscript
-- Generate filename
fn generateFilename obj:Node namingMode:Integer prefix:String sceneBaseName:String useLowercase:Boolean replaceSpaces:Boolean counter:Integer
-- Returns: String (filename)

-- Prepare object
fn prepareObject obj:Node resetXform:Boolean centerPivot:Boolean
-- Returns: Void

-- Export object
fn exportObject obj:Node filename:String format:String exportPath:String includeAnimation:Boolean includeMaterials:Boolean embedTextures:Boolean
-- Returns: String (full file path)
```

## Contributing

Contributions are welcome! Please follow these guidelines:

1. Maintain existing code style
2. Add comments for complex logic
3. Test thoroughly before submitting
4. Update documentation for new features
5. Follow MaxScript best practices

## Support

For issues, questions, or feature requests:
1. Check this documentation first
2. Review examples directory
3. Open an issue on the repository
4. Provide scene info and error messages

## License

MIT License - See LICENSE file for details.

## Credits

Created with CTO.new

Special thanks to the 3ds Max scripting community for inspiration and best practices.
