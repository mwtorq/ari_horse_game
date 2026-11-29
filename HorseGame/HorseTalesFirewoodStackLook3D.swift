import SceneKit
import UIKit

/// Soft HT firewood stack accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFirewoodStackLook3D {

    static func applyAll(on root: SCNNode) {
        addLogs(on: root)
        addEnds(on: root)
        addRack(on: root)
        addAxe(on: root)
        addChips(on: root)
        addKindling(on: root)
        addCover(on: root)
        addBark(on: root)
        addStump(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishFirewoodStackMaterials(on: root)
    }

    private static func addLogs(on root: SCNNode) {
        if root.childNode(withName: "htWoodLogs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoodLogs"
        let p = WorldCoords3D.place(.house)
        for i in 0..<6 {
            let log = GeometryKit3D.firewoodStackLog(index: i)
            let row = i / 3; let col = i % 3
            log.position = SCNVector3(p.x + 2.0 + Float(col) * 0.35, 0.12 + Float(row) * 0.22, p.z - 2.0)
            group.addChildNode(log)
        }
        root.addChildNode(group)
    }

    private static func addEnds(on root: SCNNode) {
        if root.childNode(withName: "htWoodEnds", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoodEnds"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let e = GeometryKit3D.firewoodStackEnd(index: i)
            e.position = SCNVector3(p.x + 1.7 + Float(i % 2) * 1.2, 0.15 + Float(i / 2) * 0.25, p.z - 2.0)
            group.addChildNode(e)
        }
        root.addChildNode(group)
    }

    private static func addRack(on root: SCNNode) {
        if root.childNode(withName: "htWoodRack", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoodRack"
        let p = WorldCoords3D.place(.house)
        let r = GeometryKit3D.firewoodStackRack()
        r.position = SCNVector3(p.x + 2.35, 0, p.z - 2.0)
        group.addChildNode(r); root.addChildNode(group)
    }

    private static func addAxe(on root: SCNNode) {
        if root.childNode(withName: "htWoodAxe", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoodAxe"
        let p = WorldCoords3D.place(.house)
        let a = GeometryKit3D.firewoodStackAxe()
        a.position = SCNVector3(p.x + 3.2, 0.05, p.z - 1.7)
        group.addChildNode(a); root.addChildNode(group)
    }

    private static func addChips(on root: SCNNode) {
        if root.childNode(withName: "htWoodChips", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoodChips"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let c = GeometryKit3D.firewoodStackChip(index: i)
            c.position = SCNVector3(p.x + 2.0 + Float(i) * 0.2, 0.02, p.z - 1.6)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addKindling(on root: SCNNode) {
        if root.childNode(withName: "htWoodKindling", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoodKindling"
        let p = WorldCoords3D.place(.house)
        let k = GeometryKit3D.firewoodStackKindling()
        k.position = SCNVector3(p.x + 1.6, 0, p.z - 1.7)
        group.addChildNode(k); root.addChildNode(group)
    }

    private static func addCover(on root: SCNNode) {
        if root.childNode(withName: "htWoodCover", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoodCover"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.firewoodStackCover()
        c.position = SCNVector3(p.x + 2.35, 0.55, p.z - 2.0)
        group.addChildNode(c); root.addChildNode(group)
    }

    private static func addBark(on root: SCNNode) {
        if root.childNode(withName: "htWoodBark", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoodBark"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.firewoodStackBark(index: i)
            b.position = SCNVector3(p.x + 2.8 + Float(i) * 0.15, 0.02, p.z - 1.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addStump(on root: SCNNode) {
        if root.childNode(withName: "htWoodStump", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoodStump"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.firewoodStackStump()
        s.position = SCNVector3(p.x + 3.3, 0, p.z - 2.1)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htWoodPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoodPath"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.firewoodStackPath(index: i)
            s.position = SCNVector3(p.x + 1.8 + Float(i) * 0.45, 0, p.z - 1.3)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htWoodBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoodBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.firewoodStackBase()
        b.position = SCNVector3(p.x + 2.35, 0, p.z - 2.0)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htWoodShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoodShadow"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.firewoodStackShadow()
        s.position = SCNVector3(p.x + 2.35, 0.01, p.z - 2.0)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishFirewoodStackMaterials(on root: SCNNode) {
        let prefixes = ["htWood"]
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
