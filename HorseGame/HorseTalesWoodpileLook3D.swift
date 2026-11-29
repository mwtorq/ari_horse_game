import SceneKit
import UIKit

/// Soft HT woodpile accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWoodpileLook3D {

    static func applyAll(on root: SCNNode) {
        addLogs(on: root)
        addTarpaulin(on: root)
        addStakes(on: root)
        addSplinters(on: root)
        addWheel(on: root)
        addSaw(on: root)
        addTwine(on: root)
        addMoss(on: root)
        addCrate(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishWoodpileMaterials(on: root)
    }

    private static func addLogs(on root: SCNNode) {
        if root.childNode(withName: "htPileLogs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPileLogs"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let log = GeometryKit3D.woodpileLog(index: i)
            let row = i / 4; let col = i % 4
            log.position = SCNVector3(p.x - 2.5 + Float(col) * 0.32, 0.1 + Float(row) * 0.2, p.z + 2.2)
            group.addChildNode(log)
        }
        root.addChildNode(group)
    }

    private static func addTarpaulin(on root: SCNNode) {
        if root.childNode(withName: "htPileTarp", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPileTarp"
        let p = WorldCoords3D.place(.house)
        let t = GeometryKit3D.woodpileTarp()
        t.position = SCNVector3(p.x - 2.0, 0.5, p.z + 2.2)
        group.addChildNode(t); root.addChildNode(group)
    }

    private static func addStakes(on root: SCNNode) {
        if root.childNode(withName: "htPileStakes", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPileStakes"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let s = GeometryKit3D.woodpileStake(index: i)
            s.position = SCNVector3(p.x - 2.7 + Float(i) * 1.4, 0, p.z + 2.2)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addSplinters(on root: SCNNode) {
        if root.childNode(withName: "htPileSplinters", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPileSplinters"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let s = GeometryKit3D.woodpileSplinter(index: i)
            s.position = SCNVector3(p.x - 2.4 + Float(i) * 0.25, 0.02, p.z + 2.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addWheel(on root: SCNNode) {
        if root.childNode(withName: "htPileWheel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPileWheel"
        let p = WorldCoords3D.place(.house)
        let w = GeometryKit3D.woodpileWheel()
        w.position = SCNVector3(p.x - 1.3, 0.25, p.z + 2.0)
        group.addChildNode(w); root.addChildNode(group)
    }

    private static func addSaw(on root: SCNNode) {
        if root.childNode(withName: "htPileSaw", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPileSaw"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.woodpileSaw()
        s.position = SCNVector3(p.x - 1.5, 0.05, p.z + 2.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addTwine(on root: SCNNode) {
        if root.childNode(withName: "htPileTwine", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPileTwine"
        let p = WorldCoords3D.place(.house)
        let t = GeometryKit3D.woodpileTwine()
        t.position = SCNVector3(p.x - 2.0, 0.35, p.z + 2.2)
        group.addChildNode(t); root.addChildNode(group)
    }

    private static func addMoss(on root: SCNNode) {
        if root.childNode(withName: "htPileMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPileMoss"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let m = GeometryKit3D.woodpileMoss(index: i)
            m.position = SCNVector3(p.x - 2.6 + Float(i) * 0.3, 0.02, p.z + 1.9)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addCrate(on root: SCNNode) {
        if root.childNode(withName: "htPileCrate", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPileCrate"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.woodpileCrate()
        c.position = SCNVector3(p.x - 3.0, 0, p.z + 2.0)
        group.addChildNode(c); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htPilePath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPilePath"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.woodpilePath(index: i)
            s.position = SCNVector3(p.x - 2.5 + Float(i) * 0.45, 0, p.z + 1.6)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htPileBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPileBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.woodpileBase()
        b.position = SCNVector3(p.x - 2.0, 0, p.z + 2.2)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htPileShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPileShadow"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.woodpileShadow()
        s.position = SCNVector3(p.x - 2.0, 0.01, p.z + 2.2)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishWoodpileMaterials(on root: SCNNode) {
        let prefixes = ["htPile"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.92 }
                mat.metalness.contents = 0.02
            }
        }
    }
}
