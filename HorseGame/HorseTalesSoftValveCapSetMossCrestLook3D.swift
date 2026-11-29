import SceneKit
import UIKit

/// Soft HT SoftValveCapSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftValveCapSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECHBlooms(on: root)
        addECHStems(on: root)
        addECHLeaves(on: root)
        addECHBees(on: root)
        addECHDew(on: root)
        addECHGrass(on: root)
        addECHButterfly(on: root)
        addECHStone(on: root)
        addECHSoil(on: root)
        addECHCloth(on: root)
        addECHBase(on: root)
        addECHShadow(on: root)
        polishSoftValveCapSetMossCrestMaterials(on: root)
    }

    private static func addECHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softValveCapSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECHStems(on root: SCNNode) {
        if root.childNode(withName: "htECHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softValveCapSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softValveCapSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECHBees(on root: SCNNode) {
        if root.childNode(withName: "htECHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softValveCapSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECHDew(on root: SCNNode) {
        if root.childNode(withName: "htECHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softValveCapSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECHGrass(on root: SCNNode) {
        if root.childNode(withName: "htECHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softValveCapSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softValveCapSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECHStone(on root: SCNNode) {
        if root.childNode(withName: "htECHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softValveCapSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECHSoil(on root: SCNNode) {
        if root.childNode(withName: "htECHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softValveCapSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECHCloth(on root: SCNNode) {
        if root.childNode(withName: "htECHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softValveCapSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECHBase(on root: SCNNode) {
        if root.childNode(withName: "htECHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softValveCapSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECHShadow(on root: SCNNode) {
        if root.childNode(withName: "htECHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softValveCapSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftValveCapSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
