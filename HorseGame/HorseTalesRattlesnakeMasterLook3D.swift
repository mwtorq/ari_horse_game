import SceneKit
import UIKit

/// Soft HT RattlesnakeMaster accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesRattlesnakeMasterLook3D {

    static func applyAll(on root: SCNNode) {
        addRsmBlooms(on: root)
        addRsmStems(on: root)
        addRsmLeaves(on: root)
        addRsmBees(on: root)
        addRsmDew(on: root)
        addRsmGrass(on: root)
        addRsmButterfly(on: root)
        addRsmStone(on: root)
        addRsmSoil(on: root)
        addRsmCloth(on: root)
        addRsmBase(on: root)
        addRsmShadow(on: root)
        polishRattlesnakeMasterMaterials(on: root)
    }

    private static func addRsmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRsmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsmBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.rattlesnakeMasterBloom(index: i)
            b.position = SCNVector3(p.x + -0.3 + Float(i % 4) * 0.12, 0.26, p.z + 0.6 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRsmStems(on root: SCNNode) {
        if root.childNode(withName: "htRsmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsmStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.rattlesnakeMasterStem(index: i)
            st.position = SCNVector3(p.x + -0.3 + Float(i % 4) * 0.12, 0.13, p.z + 0.6 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRsmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRsmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsmLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.rattlesnakeMasterLeaf(index: i)
            l.position = SCNVector3(p.x + -0.35 + Float(i) * 0.12, 0.29, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRsmBees(on root: SCNNode) {
        if root.childNode(withName: "htRsmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsmBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.rattlesnakeMasterBee(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.12, 0.36, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRsmDew(on root: SCNNode) {
        if root.childNode(withName: "htRsmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsmDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.rattlesnakeMasterDew(index: i)
            d.position = SCNVector3(p.x + -0.25 + Float(i) * 0.08, 0.14, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRsmGrass(on root: SCNNode) {
        if root.childNode(withName: "htRsmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsmGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.rattlesnakeMasterGrass(index: i)
            g.position = SCNVector3(p.x + -0.4 + Float(i) * 0.1, 0.28, p.z + 0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRsmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRsmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsmButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.rattlesnakeMasterButterfly(index: i)
            b.position = SCNVector3(p.x + -0.15 + Float(i) * 0.2, 0.42, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRsmStone(on root: SCNNode) {
        if root.childNode(withName: "htRsmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsmStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.rattlesnakeMasterStone(index: i)
            st.position = SCNVector3(p.x + -0.45 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRsmSoil(on root: SCNNode) {
        if root.childNode(withName: "htRsmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsmSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.rattlesnakeMasterSoil()
        so.position = SCNVector3(p.x + -0.15, 0.03, p.z + 0.65)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addRsmCloth(on root: SCNNode) {
        if root.childNode(withName: "htRsmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsmCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.rattlesnakeMasterCloth()
        c.position = SCNVector3(p.x + -0.15, 0.04, p.z + 0.65)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addRsmBase(on root: SCNNode) {
        if root.childNode(withName: "htRsmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsmBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.rattlesnakeMasterBase()
        b.position = SCNVector3(p.x + -0.15, 0.01, p.z + 0.65)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addRsmShadow(on root: SCNNode) {
        if root.childNode(withName: "htRsmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRsmShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.rattlesnakeMasterShadow()
        sh.position = SCNVector3(p.x + -0.15, 0.005, p.z + 0.65)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishRattlesnakeMasterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
