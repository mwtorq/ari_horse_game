import SceneKit
import UIKit

/// Soft HT cider press accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCiderPressLook3D {

    static func applyAll(on root: SCNNode) {
        addPressFrame(on: root)
        addAppleBins(on: root)
        addPomacePile(on: root)
        addCiderBarrels(on: root)
        addCrushTrough(on: root)
        addScrewJack(on: root)
        addJuicePails(on: root)
        addPressCloths(on: root)
        addOrchardLadder(on: root)
        addMustJugs(on: root)
        addPressBench(on: root)
        addDripTray(on: root)
        polishCiderPressMaterials(on: root)
    }

    // MARK: - PressFrame

    /// Soft pressframe accent.
    private static func addPressFrame(on root: SCNNode) {
        if root.childNode(withName: "htCiderPress", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCiderPress"
        let p = WorldCoords3D.place(.orchard)
        let press = GeometryKit3D.ciderPressFrame()
        press.position = SCNVector3(p.x + 5.0, 0, p.z + 4.0)
        group.addChildNode(press)
        root.addChildNode(group)
    }

    // MARK: - AppleBins

    /// Soft applebins accent.
    private static func addAppleBins(on root: SCNNode) {
        if root.childNode(withName: "htAppleBins", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htAppleBins"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let bin = GeometryKit3D.ciderAppleBin(index: i)
            bin.position = SCNVector3(p.x + 3.5 + Float(i) * 0.85, 0, p.z + 2.5)
            group.addChildNode(bin)
        }
        root.addChildNode(group)
    }

    // MARK: - PomacePile

    /// Soft pomacepile accent.
    private static func addPomacePile(on root: SCNNode) {
        if root.childNode(withName: "htPomacePile", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPomacePile"
        let p = WorldCoords3D.place(.orchard)
        let pile = GeometryKit3D.pomacePile()
        pile.position = SCNVector3(p.x + 6.5, 0, p.z + 3.0)
        group.addChildNode(pile)
        root.addChildNode(group)
    }

    // MARK: - CiderBarrels

    /// Soft ciderbarrels accent.
    private static func addCiderBarrels(on root: SCNNode) {
        if root.childNode(withName: "htCiderBarrels", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCiderBarrels"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let barrel = GeometryKit3D.ciderBarrel(index: i)
            barrel.position = SCNVector3(p.x + 4.0 + Float(i) * 0.75, 0, p.z + 5.5)
            group.addChildNode(barrel)
        }
        root.addChildNode(group)
    }

    // MARK: - CrushTrough

    /// Soft crushtrough accent.
    private static func addCrushTrough(on root: SCNNode) {
        if root.childNode(withName: "htCrushTrough", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCrushTrough"
        let p = WorldCoords3D.place(.orchard)
        let trough = GeometryKit3D.appleCrushTrough()
        trough.position = SCNVector3(p.x + 6.0, 0, p.z + 4.8)
        group.addChildNode(trough)
        root.addChildNode(group)
    }

    // MARK: - ScrewJack

    /// Soft screwjack accent.
    private static func addScrewJack(on root: SCNNode) {
        if root.childNode(withName: "htScrewJack", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htScrewJack"
        let p = WorldCoords3D.place(.orchard)
        let jack = GeometryKit3D.ciderScrewJack()
        jack.position = SCNVector3(p.x + 5.0, 1.4, p.z + 4.0)
        group.addChildNode(jack)
        root.addChildNode(group)
    }

    // MARK: - JuicePails

    /// Soft juicepails accent.
    private static func addJuicePails(on root: SCNNode) {
        if root.childNode(withName: "htJuicePails", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htJuicePails"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let pail = GeometryKit3D.ciderJuicePail(index: i)
            pail.position = SCNVector3(p.x + 3.2 + Float(i) * 0.4, 0, p.z + 4.2)
            group.addChildNode(pail)
        }
        root.addChildNode(group)
    }

    // MARK: - PressCloths

    /// Soft presscloths accent.
    private static func addPressCloths(on root: SCNNode) {
        if root.childNode(withName: "htPressCloths", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPressCloths"
        let p = WorldCoords3D.place(.orchard)
        let rack = GeometryKit3D.pressClothRack()
        rack.position = SCNVector3(p.x + 7.0, 0, p.z + 5.0)
        group.addChildNode(rack)
        root.addChildNode(group)
    }

    // MARK: - OrchardLadder

    /// Soft orchardladder accent.
    private static func addOrchardLadder(on root: SCNNode) {
        if root.childNode(withName: "htCiderLadder", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htCiderLadder"
        let p = WorldCoords3D.place(.orchard)
        let ladder = GeometryKit3D.ciderOrchardLadder()
        ladder.position = SCNVector3(p.x + 2.5, 0, p.z + 3.5)
        group.addChildNode(ladder)
        root.addChildNode(group)
    }

    // MARK: - MustJugs

    /// Soft mustjugs accent.
    private static func addMustJugs(on root: SCNNode) {
        if root.childNode(withName: "htMustJugs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htMustJugs"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let jug = GeometryKit3D.ciderMustJug(index: i)
            jug.position = SCNVector3(p.x + 5.5 + Float(i) * 0.3, 0.9, p.z + 2.8)
            group.addChildNode(jug)
        }
        root.addChildNode(group)
    }

    // MARK: - PressBench

    /// Soft pressbench accent.
    private static func addPressBench(on root: SCNNode) {
        if root.childNode(withName: "htPressBench", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPressBench"
        let p = WorldCoords3D.place(.orchard)
        let bench = GeometryKit3D.ciderPressBench()
        bench.position = SCNVector3(p.x + 3.0, 0, p.z + 5.0)
        group.addChildNode(bench)
        root.addChildNode(group)
    }

    // MARK: - DripTray

    /// Soft driptray accent.
    private static func addDripTray(on root: SCNNode) {
        if root.childNode(withName: "htDripTray", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htDripTray"
        let p = WorldCoords3D.place(.orchard)
        let tray = GeometryKit3D.ciderDripTray()
        tray.position = SCNVector3(p.x + 5.0, 0.35, p.z + 4.0)
        group.addChildNode(tray)
        root.addChildNode(group)
    }

    // MARK: - Polish

    /// Soft ranch neutrals — no chrome.
    private static func polishCiderPressMaterials(on root: SCNNode) {
        let names = [
            "htCiderPress", "htAppleBins", "htPomacePile", "htCiderBarrels",
            "htCrushTrough", "htScrewJack", "htJuicePails", "htPressCloths",
            "htCiderLadder", "htMustJugs", "htPressBench", "htDripTray",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    let n = (child.name ?? "").lowercased()
                    if n.contains("grain") || n.contains("flour") || n.contains("wood") {
                        mat.roughness.contents = NSNumber(value: 0.92)
                        mat.metalness.contents = NSNumber(value: 0.02)
                    } else if n.contains("metal") || n.contains("iron") || n.contains("blade") {
                        mat.roughness.contents = NSNumber(value: 0.55)
                        mat.metalness.contents = NSNumber(value: 0.3)
                    } else {
                        mat.roughness.contents = NSNumber(value: 0.88)
                        mat.metalness.contents = NSNumber(value: 0.04)
                    }
                }
            }
        }
    }
}
