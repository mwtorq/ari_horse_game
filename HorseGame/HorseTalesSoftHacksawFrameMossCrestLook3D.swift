import SceneKit
import UIKit

/// Soft HT SoftHacksawFrameMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHacksawFrameMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDBBlooms(on: root)
        addDDBStems(on: root)
        addDDBLeaves(on: root)
        addDDBBees(on: root)
        addDDBDew(on: root)
        addDDBGrass(on: root)
        addDDBButterfly(on: root)
        addDDBStone(on: root)
        addDDBSoil(on: root)
        addDDBCloth(on: root)
        addDDBBase(on: root)
        addDDBShadow(on: root)
        polishSoftHacksawFrameMossCrestMaterials(on: root)
    }

    private static func addDDBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHacksawFrameMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDBStems(on root: SCNNode) {
        if root.childNode(withName: "htDDBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHacksawFrameMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHacksawFrameMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDBBees(on root: SCNNode) {
        if root.childNode(withName: "htDDBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHacksawFrameMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDBDew(on root: SCNNode) {
        if root.childNode(withName: "htDDBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHacksawFrameMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHacksawFrameMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHacksawFrameMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDBStone(on root: SCNNode) {
        if root.childNode(withName: "htDDBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHacksawFrameMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHacksawFrameMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHacksawFrameMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDBBase(on root: SCNNode) {
        if root.childNode(withName: "htDDBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHacksawFrameMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHacksawFrameMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHacksawFrameMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
