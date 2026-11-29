import SceneKit
import UIKit

/// Soft HT SoftCapoMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapoMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRkuBlooms(on: root)
        addRkuStems(on: root)
        addRkuLeaves(on: root)
        addRkuBees(on: root)
        addRkuDew(on: root)
        addRkuGrass(on: root)
        addRkuButterfly(on: root)
        addRkuStone(on: root)
        addRkuSoil(on: root)
        addRkuCloth(on: root)
        addRkuBase(on: root)
        addRkuShadow(on: root)
        polishSoftCapoMossCrestMaterials(on: root)
    }

    private static func addRkuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRkuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkuBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapoMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRkuStems(on root: SCNNode) {
        if root.childNode(withName: "htRkuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkuStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapoMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRkuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRkuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkuLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapoMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRkuBees(on root: SCNNode) {
        if root.childNode(withName: "htRkuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkuBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapoMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRkuDew(on root: SCNNode) {
        if root.childNode(withName: "htRkuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkuDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapoMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRkuGrass(on root: SCNNode) {
        if root.childNode(withName: "htRkuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkuGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapoMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRkuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRkuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkuButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapoMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRkuStone(on root: SCNNode) {
        if root.childNode(withName: "htRkuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkuStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapoMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRkuSoil(on root: SCNNode) {
        if root.childNode(withName: "htRkuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkuSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapoMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRkuCloth(on root: SCNNode) {
        if root.childNode(withName: "htRkuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkuCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapoMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRkuBase(on root: SCNNode) {
        if root.childNode(withName: "htRkuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkuBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapoMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRkuShadow(on root: SCNNode) {
        if root.childNode(withName: "htRkuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkuShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCapoMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapoMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
