import SceneKit
import UIKit

/// Soft HT SoftGirthRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWHBlooms(on: root)
        addHWHStems(on: root)
        addHWHLeaves(on: root)
        addHWHBees(on: root)
        addHWHDew(on: root)
        addHWHGrass(on: root)
        addHWHButterfly(on: root)
        addHWHStone(on: root)
        addHWHSoil(on: root)
        addHWHCloth(on: root)
        addHWHBase(on: root)
        addHWHShadow(on: root)
        polishSoftGirthRingMossCrestMaterials(on: root)
    }

    private static func addHWHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWHStems(on root: SCNNode) {
        if root.childNode(withName: "htHWHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWHBees(on root: SCNNode) {
        if root.childNode(withName: "htHWHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWHDew(on root: SCNNode) {
        if root.childNode(withName: "htHWHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWHStone(on root: SCNNode) {
        if root.childNode(withName: "htHWHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWHBase(on root: SCNNode) {
        if root.childNode(withName: "htHWHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
