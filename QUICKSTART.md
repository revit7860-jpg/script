# Quick Start Guide

Get started with the 3ds Max Scripts in 5 minutes!

## Installation (30 seconds)

1. Download the repository
2. Open 3ds Max
3. Drag `SceneOrganizer.ms` into the viewport
4. The tool will appear - you're ready to go!

## First Use - Scene Organizer

### Task: Rename all your objects with a consistent naming scheme

**Steps:**
1. Select the objects you want to rename (or press `Ctrl+A` for all)
2. In the Scene Organizer dialog:
   - Type a **Prefix**: `"Asset_"`
   - Leave **Suffix** blank
   - Check **Add Sequential Numbers**
   - Click **Rename Selected**
3. Done! Your objects are now named `Asset_001`, `Asset_002`, etc.

### Task: Organize your messy scene into layers

**Steps:**
1. In the Scene Organizer dialog:
   - Check **Organize by Object Type**
   - Click **Create Layers**
2. Done! All cameras in one layer, lights in another, geometry organized by type

### Task: Clean up before exporting

**Steps:**
1. Select all geometry: `Select > Select All` or press `Ctrl+A`
2. Click **Reset XForm**
3. Enable both cleanup options:
   - ✓ **Delete Empty Layers**
   - ✓ **Delete Unused Materials**
4. Click **Clean Scene**
5. Done! Scene is clean and ready for export

## First Use - Material Library Manager

### Task: Create a reusable material library

**Steps:**
1. Drag `MaterialLibraryManager.ms` into viewport
2. Click **Export All Scene Materials**
3. Save as `MyProject_Materials.mat`
4. Done! You can now import these materials into any scene

### Task: Share materials between scenes

**Steps:**
1. In a new scene, run `MaterialLibraryManager.ms`
2. Click **Import Material Library**
3. Select your `.mat` file
4. Select a material from the dropdown
5. Select objects in your scene
6. Click **Assign to Selected Objects**
7. Done! Materials applied

## First Use - Export Helper

### Task: Export all objects as individual FBX files

**Steps:**
1. Drag `ExportHelper.ms` into viewport
2. Set **Format**: FBX
3. Click **Browse** and choose output folder
4. Set naming to **Use Object Names**
5. Check these options:
   - ✓ **Export Each Object Separately**
   - ✓ **Reset XForm Before Export**
6. Click **Export**
7. Done! Each object is now an FBX file ready for your game engine

### Task: Export scene for Unity/Unreal

**Steps:**
1. In Export Helper:
   - Format: **FBX**
   - FBX Version: **FBX 2020**
   - ✓ **Include Materials**
   - ✓ **Reset XForm Before Export**
   - ✓ **Export Each Object Separately**
2. Click **Export**
3. Import FBX files into Unity/Unreal
4. Done!

## Common Workflows

### Workflow 1: Asset Preparation Pipeline

Perfect for game development or asset libraries.

```
1. Open your scene
2. Run SceneOrganizer.ms
   → Rename objects with "Asset_" prefix
   → Reset XForm on all objects
3. Run ExportHelper.ms
   → Format: FBX
   → Export each object separately
   → Include materials
4. Import into game engine
```

**Time: 2 minutes**

### Workflow 2: Scene Cleanup and Organization

Perfect for messy inherited scenes.

```
1. Open scene
2. Run SceneOrganizer.ms
   → Generate Report (see what you're working with)
   → Organize by Object Type
   → Delete Empty Layers
   → Delete Unused Materials
   → Reset XForm on geometry
3. Save scene
```

**Time: 1 minute**

### Workflow 3: Material Library Creation

Perfect for establishing project standards.

```
1. Create sample objects
2. Apply and configure your materials
3. Run MaterialLibraryManager.ms
   → Export All Scene Materials
   → Save as "ProjectName_Materials.mat"
4. Share .mat file with team
5. Team imports materials in their scenes
```

**Time: 5 minutes one-time setup**

## Tips for Success

1. **Start Simple**: Try scripts on a simple scene first
2. **Use Undo**: All operations support `Ctrl+Z`
3. **Read Tool Tips**: Hover over buttons for quick help
4. **Check Listener**: Open `F11` to see script output
5. **Save First**: Always save before major operations

## Getting Help

- **Full Documentation**: See `DOCUMENTATION.md`
- **Code Examples**: Check `examples/` folder
- **Troubleshooting**: See DOCUMENTATION.md → Troubleshooting section

## Next Steps

1. ✓ You've completed the quick start!
2. → Read `README.md` for detailed feature list
3. → Read `DOCUMENTATION.md` for advanced usage
4. → Check `examples/` for code samples
5. → Add scripts to your toolbar for quick access

## Keyboard Shortcuts Reminder

- `Ctrl+A` - Select All
- `Ctrl+Z` - Undo
- `F11` - MaxScript Listener (see script output)
- `H` - Select by Name dialog

---

**You're all set!** Start using the scripts and streamline your 3D workflow.

For detailed documentation, see `DOCUMENTATION.md`.
