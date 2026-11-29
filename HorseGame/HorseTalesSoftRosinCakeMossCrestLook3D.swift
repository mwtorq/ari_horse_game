import SceneKit
import UIKit

/// Soft HT SoftRosinCakeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosinCakeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTkuBlooms(on: root)
        addTkuStems(on: root)
        addTkuLeaves(on: root)
        addTkuBees(on: root)
        addTkuDew(on: root)
        addTkuGrass(on: root)
        addTkuButterfly(on: root)
        addTkuStone(on: root)
        addTkuSoil(on: root)
        addTkuCloth(on: root)
        addTkuBase(on: root)
        addTkuShadow(on: root)
        polishSoftRosinCakeMossCrestMaterials(on: root)
    }

    private static func addTkuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTkuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkuBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosinCakeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkuStems(on root: SCNNode) {
        if root.childNode(withName: "htTkuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkuStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosinCakeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTkuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTkuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkuLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosinCakeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTkuBees(on root: SCNNode) {
        if root.childNode(withName: "htTkuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkuBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosinCakeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkuDew(on root: SCNNode) {
        if root.childNode(withName: "htTkuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkuDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosinCakeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTkuGrass(on root: SCNNode) {
        if root.childNode(withName: "htTkuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkuGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosinCakeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTkuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTkuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkuButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosinCakeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkuStone(on root: SCNNode) {
        if root.childNode(withName: "htTkuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkuStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosinCakeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTkuSoil(on root: SCNNode) {
        if root.childNode(withName: "htTkuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkuSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRosinCakeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkuCloth(on root: SCNNode) {
        if root.childNode(withName: "htTkuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkuCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRosinCakeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkuBase(on root: SCNNode) {
        if root.childNode(withName: "htTkuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkuBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRosinCakeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkuShadow(on root: SCNNode) {
        if root.childNode(withName: "htTkuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkuShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRosinCakeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosinCakeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
