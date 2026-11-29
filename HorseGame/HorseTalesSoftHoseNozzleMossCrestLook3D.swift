import SceneKit
import UIKit

/// Soft HT SoftHoseNozzleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoseNozzleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMWBlooms(on: root)
        addDMWStems(on: root)
        addDMWLeaves(on: root)
        addDMWBees(on: root)
        addDMWDew(on: root)
        addDMWGrass(on: root)
        addDMWButterfly(on: root)
        addDMWStone(on: root)
        addDMWSoil(on: root)
        addDMWCloth(on: root)
        addDMWBase(on: root)
        addDMWShadow(on: root)
        polishSoftHoseNozzleMossCrestMaterials(on: root)
    }

    private static func addDMWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMWBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoseNozzleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMWStems(on root: SCNNode) {
        if root.childNode(withName: "htDMWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMWStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoseNozzleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMWLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoseNozzleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMWBees(on root: SCNNode) {
        if root.childNode(withName: "htDMWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMWBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoseNozzleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMWDew(on root: SCNNode) {
        if root.childNode(withName: "htDMWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMWDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoseNozzleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMWGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoseNozzleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMWButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoseNozzleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMWStone(on root: SCNNode) {
        if root.childNode(withName: "htDMWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMWStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoseNozzleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMWSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoseNozzleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMWCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoseNozzleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMWBase(on root: SCNNode) {
        if root.childNode(withName: "htDMWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMWBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoseNozzleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMWShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoseNozzleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoseNozzleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
