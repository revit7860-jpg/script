# 3ds Max Scene Organizer

A comprehensive utility script for Autodesk 3ds Max that provides batch operations and scene management tools to streamline your 3D workflow.

## Features

### 🏷️ Batch Rename
- Add custom prefixes and suffixes to selected objects
- Automatically add sequential numbers with padding
- Preserve object hierarchy and relationships
- Undo support for all operations

### 📁 Layer Organization
- Automatically organize objects by type (Geometry, Camera, Light, etc.)
- Group objects by material assignment
- Create and manage layers efficiently
- Non-destructive layer organization

### 🔄 Transform Operations
- **Reset XForm**: Reset transformations and collapse modifier stack
- **Reset Pivot**: Move pivot points to object centers
- **Freeze Transform**: Reset transform values to identity

### 🧹 Scene Cleanup
- Delete empty layers automatically
- Remove unused materials from the scene
- Keep your scene file clean and optimized
- Reduce file size and improve performance

### 📊 Scene Report
- Generate detailed scene statistics
- View object counts by type
- Check polygon and vertex counts
- Monitor material and layer usage

## Installation

### Method 1: Drag and Drop
1. Download the `SceneOrganizer.ms` file
2. Drag and drop it into the 3ds Max viewport
3. The tool will appear in your viewport

### Method 2: MaxScript Menu
1. Go to **Scripting > Run Script** in 3ds Max
2. Browse to and select `SceneOrganizer.ms`
3. Click **Open** to run the script

### Method 3: Add to Toolbar (Recommended)
1. Go to **Customize > Customize User Interface**
2. Select the **Toolbars** tab
3. In the **Category** dropdown, select **Tools**
4. Find **Scene Organizer** in the list
5. Drag it to your desired toolbar location

### Method 4: Startup Script
To load automatically when 3ds Max starts:
1. Copy `SceneOrganizer.ms` to:
   - `C:\Users\[Username]\AppData\Local\Autodesk\3dsMax\[Version]\ENU\scripts\Startup\`
2. Restart 3ds Max

## Usage

### Batch Renaming Objects
1. Select the objects you want to rename
2. Enter a **Prefix** (e.g., "Prop_")
3. Enter a **Suffix** (e.g., "_LOD0")
4. Enable **Add Sequential Numbers** for automatic numbering
5. Set the **Start Number** (default: 1)
6. Click **Rename Selected**

**Example**: With prefix "Tree_" and suffix "_High", object will be renamed to "Tree_001_High", "Tree_002_High", etc.

### Organizing Layers
1. Check **Organize by Object Type** to group by object class
2. Check **Organize by Material** to group by material assignment
3. Click **Create Layers**
4. Objects will be automatically organized into appropriate layers

### Transform Operations
- **Reset XForm**: Select objects and click to reset all transformations
- **Reset Pivot**: Centers the pivot point of selected objects
- **Freeze Transform**: Resets position/rotation/scale values to default

### Cleaning Your Scene
1. Enable **Delete Empty Layers** to remove unused layers
2. Enable **Delete Unused Materials** to clean material library
3. Click **Clean Scene**
4. Review the cleanup report

### Generating Reports
1. Click **Generate Report**
2. View detailed scene statistics in the text area
3. Use this to monitor scene complexity and optimization

## System Requirements

- **Software**: Autodesk 3ds Max (2018 or later recommended)
- **Language**: MAXScript
- **OS**: Windows (as required by 3ds Max)

## Compatibility

This script has been tested with:
- 3ds Max 2020
- 3ds Max 2021
- 3ds Max 2022
- 3ds Max 2023
- 3ds Max 2024

Should work with older versions (2018+) but may require minor adjustments.

## Tips & Best Practices

1. **Always use Undo**: All operations support 3ds Max's undo system. If something goes wrong, press `Ctrl+Z`
2. **Test on Simple Scenes First**: Try the script on a simple scene before using it on production files
3. **Backup Your Work**: Always save before running batch operations
4. **Layer Naming**: Layer names are automatically generated based on object types or material names
5. **Sequential Numbering**: Uses 3-digit padding (001, 002, etc.) for better file organization

## Troubleshooting

### Script doesn't appear after running
- Make sure you have the **Listener** window open to see any error messages
- Check that the file is a valid `.ms` file with correct syntax

### "Please select objects" message
- Some operations require objects to be selected first
- Make sure you have objects selected before clicking operation buttons

### Layers not organizing correctly
- Verify that objects have materials assigned (for material-based organization)
- Check that objects are valid geometry types

### Report shows 0 polygons
- The polycount function works on polygon-based geometry
- NURBS or patch surfaces may not report polygon counts

## License

MIT License - Feel free to modify and use in your projects.

## Contributing

Contributions are welcome! If you have suggestions for improvements or find bugs, please open an issue or submit a pull request.

## Changelog

### Version 1.0.0
- Initial release
- Batch rename functionality
- Layer organization by type and material
- Transform operations (Reset XForm, Reset Pivot, Freeze Transform)
- Scene cleanup tools
- Scene report generator

## Author

Created with CTO.new

## Support

For issues, questions, or feature requests, please open an issue on the repository.
