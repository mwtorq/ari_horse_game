import SceneKit
import UIKit

/// Soft HT SoftGirthStringMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthStringMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVHBlooms(on: root)
        addHVHStems(on: root)
        addHVHLeaves(on: root)
        addHVHBees(on: root)
        addHVHDew(on: root)
        addHVHGrass(on: root)
        addHVHButterfly(on: root)
        addHVHStone(on: root)
        addHVHSoil(on: root)
        addHVHCloth(on: root)
        addHVHBase(on: root)
        addHVHShadow(on: root)
        polishSoftGirthStringMossCrestMaterials(on: root)
    }

    private static func addHVHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthStringMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVHStems(on root: SCNNode) {
        if root.childNode(withName: "htHVHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthStringMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthStringMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVHBees(on root: SCNNode) {
        if root.childNode(withName: "htHVHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthStringMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVHDew(on root: SCNNode) {
        if root.childNode(withName: "htHVHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthStringMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthStringMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthStringMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVHStone(on root: SCNNode) {
        if root.childNode(withName: "htHVHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthStringMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGirthStringMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGirthStringMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVHBase(on root: SCNNode) {
        if root.childNode(withName: "htHVHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGirthStringMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGirthStringMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthStringMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
