# GrowSide - Art Bible

## Art Direction
- **Style**: American city style " vida de quebrada" (Brazilian context with American aesthetics)
- **Color Palette**: Warm tones for daylight, cool neon for night, desaturated for indoors
- **Shape Language**: Rectilinear buildings, rounded corners on consumer goods, cylindrical pipes/vents
- **Materials**: PBR with ORM packing, reasonable roughness variation, metallic 0 or 1 (no "plastic zone")
- **Lighting**: Directional light with warm color key, ambient orange/blue contrast, SSAO, bloom on emissive only
- **Scale**: 1 unit = 1 meter, player height ~1.8m

## Style Lines
- **Silhouette**: Buildings have distinct rooflines; props have readable silhouettes at small scale
- **Detail Density**: High detail on hero assets, reduced detail on background props
- **Lighting**: Natural light has slight warm bias; artificial light (neon) has cool contrast
- **Transparency**: Alpha scissor for foliage/grates; alpha hash for fades; full alpha only for glass/water

## Naming & Files
- **3D Models**: `res://assets/models/<category>/<name>.glb` 
- **Materials**: `res://assets/materials/<name>.tres` (ORM packed where possible)
- **Naming**: `SM_PropName` for static meshes, `CM_CharacterName` for characters
- **Source files**: `art/source/<category>/<name>.*` (blend, png, etc.) with `.gdignore`

## Asset Categories
1. **Architecture**: Houses, stores, warehouses, signs
2. **Vegetation**: Trees, grass, bushes (American varieties)
3. **Vehicles**: Cars, motorcycles, bicycles
4. **Props**: Furniture, street furniture, decorative items
5. **NPCs**: Character models, clothing
6. **UI/HUD**: Icons, panels, indicators
7. **Effects**: Particles, shaders, decals

## Production Phases
- **CONCEPT**: Sketches, reference images, style frames
- **BLOCKOUT**: Primitive meshes at real scale, collision, reach testing
- **PRODUCTION**: High-poly cleanup, PBR textures, normal maps, collision meshes
- **INTEGRATED**: Imported, verified in Godot, referenced in scenes, commit-ready
