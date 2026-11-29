import SceneKit
import UIKit

/// Soft HT potting bench accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPottingBenchLook3D {

    static func applyAll(on root: SCNNode) {
        addTop(on: root)
        addLegs(on: root)
        addPots(on: root)
        addSoil(on: root)
        addTools(on: root)
        addShelf(on: root)
        addSeedPackets(on: root)
        addWateringCan(on: root)
        addApron(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishPottingBenchMaterials(on: root)
    }

    private static func addTop(on root: SCNNode) {
        if root.childNode(withName: "htPotTop", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPotTop"
        let p = WorldCoords3D.place(.gardenPlots)
        let t = GeometryKit3D.pottingBenchTop()
        t.position = SCNVector3(p.x - 1.5, 0, p.z - 1.2)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addLegs(on root: SCNNode) {
        if root.childNode(withName: "htPotLegs", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPotLegs"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let leg = GeometryKit3D.pottingBenchLeg(index: i)
            let x: Float = (i % 2 == 0) ? -0.7 : 0.7
            let z: Float = (i < 2) ? -0.25 : 0.25
            leg.position = SCNVector3(p.x - 1.5 + x, 0, p.z - 1.2 + z)
            group.addChildNode(leg)
        }
        root.addChildNode(group)
    }

    private static func addPots(on root: SCNNode) {
        if root.childNode(withName: "htPotPots", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPotPots"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let pot = GeometryKit3D.pottingBenchPot(index: i)
            pot.position = SCNVector3(p.x - 2.0 + Float(i) * 0.35, 0.85, p.z - 1.2)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    }

    private static func addSoil(on root: SCNNode) {
        if root.childNode(withName: "htPotSoil", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPotSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let soil = GeometryKit3D.pottingBenchSoil()
        soil.position = SCNVector3(p.x - 1.5, 0.82, p.z - 1.0)
        group.addChildNode(soil)
        root.addChildNode(group)
    }

    private static func addTools(on root: SCNNode) {
        if root.childNode(withName: "htPotTools", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPotTools"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let tool = GeometryKit3D.pottingBenchTool(index: i)
            tool.position = SCNVector3(p.x - 1.0 + Float(i) * 0.2, 0.85, p.z - 1.35)
            group.addChildNode(tool)
        }
        root.addChildNode(group)
    }

    private static func addShelf(on root: SCNNode) {
        if root.childNode(withName: "htPotShelf", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPotShelf"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.pottingBenchShelf()
        s.position = SCNVector3(p.x - 1.5, 0.35, p.z - 1.2)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addSeedPackets(on root: SCNNode) {
        if root.childNode(withName: "htPotSeeds", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPotSeeds"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let seed = GeometryKit3D.pottingBenchSeed(index: i)
            seed.position = SCNVector3(p.x - 1.8 + Float(i) * 0.15, 0.88, p.z - 1.0)
            group.addChildNode(seed)
        }
        root.addChildNode(group)
    }

    private static func addWateringCan(on root: SCNNode) {
        if root.childNode(withName: "htPotCan", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPotCan"
        let p = WorldCoords3D.place(.gardenPlots)
        let can = GeometryKit3D.pottingBenchCan()
        can.position = SCNVector3(p.x - 0.7, 0.85, p.z - 1.15)
        group.addChildNode(can)
        root.addChildNode(group)
    }

    private static func addApron(on root: SCNNode) {
        if root.childNode(withName: "htPotApron", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPotApron"
        let p = WorldCoords3D.place(.gardenPlots)
        let a = GeometryKit3D.pottingBenchApron()
        a.position = SCNVector3(p.x - 2.3, 0.5, p.z - 1.2)
        group.addChildNode(a)
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htPotPath", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPotPath"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.pottingBenchPath(index: i)
            s.position = SCNVector3(p.x - 2.0 + Float(i) * 0.5, 0, p.z - 0.6)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htPotBase", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPotBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.pottingBenchBase()
        b.position = SCNVector3(p.x - 1.5, 0, p.z - 1.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htPotShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPotShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.pottingBenchShadow()
        s.position = SCNVector3(p.x - 1.5, 0.01, p.z - 1.2)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func polishPottingBenchMaterials(on root: SCNNode) {
        let prefixes = ["htPot"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.9 }
                mat.metalness.contents = 0.02
            }
        }
    }
}
