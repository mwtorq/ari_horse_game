import SceneKit
import UIKit

/// Soft HT root-cellar accents near barn — earth door, shelves, crates, jars, potato bins, cool mist.
/// Sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesRootCellarLook3D {

    static func applyAll(on root: SCNNode) {
        addEarthDoor(on: root)
        addRootShelves(on: root)
        addPotatoBins(on: root)
        addPreserveJars(on: root)
        addCarrotCrates(on: root)
        addOnionBraids(on: root)
        addCoolingVents(on: root)
        addStoneSteps(on: root)
        addAppleBarrels(on: root)
        addTurnipSacks(on: root)
        addLanternHook(on: root)
        addDampMoss(on: root)
        polishRootCellarMaterials(on: root)
    }

    // MARK: - Earth door

    /// Soft bermed root-cellar door.
    private static func addEarthDoor(on root: SCNNode) {
        if root.childNode(withName: "htRootCellarDoor", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRootCellarDoor"
        let p = WorldCoords3D.place(.barn)
        let door = GeometryKit3D.rootCellarDoor()
        door.position = SCNVector3(p.x - 7.0, 0, p.z + 5.5)
        group.addChildNode(door)
        root.addChildNode(group)
    }

    // MARK: - Shelves

    /// Soft root vegetable shelves.
    private static func addRootShelves(on root: SCNNode) {
        if root.childNode(withName: "htRootShelves", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htRootShelves"
        let p = WorldCoords3D.place(.barn)
        let shelves = GeometryKit3D.rootCellarShelves()
        shelves.position = SCNVector3(p.x - 8.5, 0, p.z + 6.5)
        group.addChildNode(shelves)
        root.addChildNode(group)
    }

    // MARK: - Potato bins

    /// Soft potato storage bins.
    private static func addPotatoBins(on root: SCNNode) {
        if root.childNode(withName: "htPotatoBins", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPotatoBins"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let bin = GeometryKit3D.potatoBin(index: i)
            bin.position = SCNVector3(p.x - 6.0 - Float(i) * 0.85, 0, p.z + 4.5)
            group.addChildNode(bin)
        }
        root.addChildNode(group)
    }

    // MARK: - Preserve jars

    /// Soft preserve / pickle jars.
    private static func addPreserveJars(on root: SCNNode) {
        if root.childNode(withName: "htPreserveJars", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPreserveJars"
        let p = WorldCoords3D.place(.barn)
        let shelf = GeometryKit3D.preserveJarShelf()
        shelf.position = SCNVector3(p.x - 8.0, 1.1, p.z + 5.0)
        group.addChildNode(shelf)
        root.addChildNode(group)
    }

    // MARK: - Carrot crates

    /// Soft carrot crates.
    private static func addCarrotCrates(on root: SCNNode) {
        if root.childNode(withName: "htCarrotCrates", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCarrotCrates"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let crate = GeometryKit3D.carrotCrate(index: i)
            crate.position = SCNVector3(p.x - 5.5 - Float(i) * 0.7, 0, p.z + 6.8)
            group.addChildNode(crate)
        }
        root.addChildNode(group)
    }

    // MARK: - Onion braids

    /// Soft hanging onion braids.
    private static func addOnionBraids(on root: SCNNode) {
        if root.childNode(withName: "htOnionBraids", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htOnionBraids"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let braid = GeometryKit3D.onionBraid(index: i)
            braid.position = SCNVector3(p.x - 7.5 + Float(i) * 0.35, 1.8, p.z + 7.0)
            group.addChildNode(braid)
        }
        root.addChildNode(group)
    }

    // MARK: - Cooling vents

    /// Soft earth cooling vents.
    private static func addCoolingVents(on root: SCNNode) {
        if root.childNode(withName: "htCoolingVents", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCoolingVents"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let vent = GeometryKit3D.cellarCoolingVent()
            vent.position = SCNVector3(p.x - 7.0 + Float(i) * 1.5, 0.15, p.z + 4.0)
            group.addChildNode(vent)
        }
        root.addChildNode(group)
    }

    // MARK: - Stone steps

    /// Soft stone steps into cellar.
    private static func addStoneSteps(on root: SCNNode) {
        if root.childNode(withName: "htCellarSteps", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCellarSteps"
        let p = WorldCoords3D.place(.barn)
        let steps = GeometryKit3D.cellarStoneSteps()
        steps.position = SCNVector3(p.x - 7.0, 0, p.z + 4.8)
        group.addChildNode(steps)
        root.addChildNode(group)
    }

    // MARK: - Apple barrels

    /// Soft apple storage barrels.
    private static func addAppleBarrels(on root: SCNNode) {
        if root.childNode(withName: "htAppleBarrels", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htAppleBarrels"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let barrel = GeometryKit3D.appleBarrel(index: i)
            barrel.position = SCNVector3(p.x - 9.0 - Float(i) * 0.9, 0, p.z + 5.5)
            group.addChildNode(barrel)
        }
        root.addChildNode(group)
    }

    // MARK: - Turnip sacks

    /// Soft burlap turnip / beet sacks.
    private static func addTurnipSacks(on root: SCNNode) {
        if root.childNode(withName: "htTurnipSacks", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htTurnipSacks"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let sack = GeometryKit3D.turnipSack(index: i)
            sack.position = SCNVector3(p.x - 5.0 - Float(i) * 0.5, 0, p.z + 5.5)
            group.addChildNode(sack)
        }
        root.addChildNode(group)
    }

    // MARK: - Lantern hook

    /// Soft hanging cellar lantern.
    private static func addLanternHook(on root: SCNNode) {
        if root.childNode(withName: "htCellarLantern", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCellarLantern"
        let p = WorldCoords3D.place(.barn)
        let lantern = GeometryKit3D.cellarLantern()
        lantern.position = SCNVector3(p.x - 7.0, 2.0, p.z + 5.8)
        group.addChildNode(lantern)
        root.addChildNode(group)
    }

    // MARK: - Damp moss

    /// Soft cool damp moss accents at berm.
    private static func addDampMoss(on root: SCNNode) {
        if root.childNode(withName: "htCellarMoss", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCellarMoss"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let moss = GeometryKit3D.cellarMossPatch(index: i)
            moss.position = SCNVector3(p.x - 6.5 - Float(i) * 0.4, 0.02, p.z + 5.0 + Float(i % 2) * 0.3)
            group.addChildNode(moss)
        }
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft cool earth tones + muted produce — ranch neutrals, no chrome.
    private static func polishRootCellarMaterials(on root: SCNNode) {
        let names = [
            "htRootCellarDoor", "htRootShelves", "htPotatoBins", "htPreserveJars",
            "htCarrotCrates", "htOnionBraids", "htCoolingVents", "htCellarSteps",
            "htAppleBarrels", "htTurnipSacks", "htCellarLantern", "htCellarMoss",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("moss") || n.contains("earth") || n.contains("dirt") {
                        mat.roughness.contents = NSNumber(value: 0.97)
                        mat.metalness.contents = NSNumber(value: 0.0)
                    } else if n.contains("jar") || n.contains("glass") {
                        mat.roughness.contents = NSNumber(value: 0.25)
                        mat.metalness.contents = NSNumber(value: 0.05)
                    } else if n.contains("lantern") || n.contains("glow") {
                        mat.roughness.contents = NSNumber(value: 0.55)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.9)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    }
                }
            }
        }
    }
}
