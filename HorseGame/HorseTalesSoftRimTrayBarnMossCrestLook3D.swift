import SceneKit
import UIKit

/// Soft HT SoftRimTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIHBlooms(on: root)
        addKIHStems(on: root)
        addKIHLeaves(on: root)
        addKIHBees(on: root)
        addKIHDew(on: root)
        addKIHGrass(on: root)
        addKIHButterfly(on: root)
        addKIHStone(on: root)
        addKIHSoil(on: root)
        addKIHCloth(on: root)
        addKIHBase(on: root)
        addKIHShadow(on: root)
        polishSoftRimTrayBarnMossCrestMaterials(on: root)
    }

    private static func addKIHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIHStems(on root: SCNNode) {
        if root.childNode(withName: "htKIHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIHBees(on root: SCNNode) {
        if root.childNode(withName: "htKIHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIHDew(on root: SCNNode) {
        if root.childNode(withName: "htKIHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIHGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIHStone(on root: SCNNode) {
        if root.childNode(withName: "htKIHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIHSoil(on root: SCNNode) {
        if root.childNode(withName: "htKIHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRimTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIHCloth(on root: SCNNode) {
        if root.childNode(withName: "htKIHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRimTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIHBase(on root: SCNNode) {
        if root.childNode(withName: "htKIHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRimTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIHShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRimTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
