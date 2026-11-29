import SceneKit
import UIKit

/// Soft HT SoftBlackJellyCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackJellyCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRuuBlooms(on: root)
        addRuuStems(on: root)
        addRuuLeaves(on: root)
        addRuuBees(on: root)
        addRuuDew(on: root)
        addRuuGrass(on: root)
        addRuuButterfly(on: root)
        addRuuStone(on: root)
        addRuuSoil(on: root)
        addRuuCloth(on: root)
        addRuuBase(on: root)
        addRuuShadow(on: root)
        polishSoftBlackJellyCrestMaterials(on: root)
    }

    private static func addRuuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRuuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRuuBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackJellyCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRuuStems(on root: SCNNode) {
        if root.childNode(withName: "htRuuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRuuStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackJellyCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRuuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRuuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRuuLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackJellyCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRuuBees(on root: SCNNode) {
        if root.childNode(withName: "htRuuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRuuBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackJellyCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRuuDew(on root: SCNNode) {
        if root.childNode(withName: "htRuuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRuuDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackJellyCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRuuGrass(on root: SCNNode) {
        if root.childNode(withName: "htRuuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRuuGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackJellyCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRuuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRuuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRuuButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackJellyCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRuuStone(on root: SCNNode) {
        if root.childNode(withName: "htRuuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRuuStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackJellyCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRuuSoil(on root: SCNNode) {
        if root.childNode(withName: "htRuuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRuuSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackJellyCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRuuCloth(on root: SCNNode) {
        if root.childNode(withName: "htRuuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRuuCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackJellyCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRuuBase(on root: SCNNode) {
        if root.childNode(withName: "htRuuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRuuBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackJellyCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRuuShadow(on root: SCNNode) {
        if root.childNode(withName: "htRuuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRuuShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlackJellyCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackJellyCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
