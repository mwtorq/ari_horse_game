import SceneKit
import UIKit

/// Soft HT Boneset accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBonesetLook3D {

    static func applyAll(on root: SCNNode) {
        addBnsBlooms(on: root)
        addBnsStems(on: root)
        addBnsLeaves(on: root)
        addBnsBees(on: root)
        addBnsDew(on: root)
        addBnsGrass(on: root)
        addBnsButterfly(on: root)
        addBnsStone(on: root)
        addBnsSoil(on: root)
        addBnsCloth(on: root)
        addBnsBase(on: root)
        addBnsShadow(on: root)
        polishBonesetMaterials(on: root)
    }

    private static func addBnsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBnsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.bonesetBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.24, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBnsStems(on root: SCNNode) {
        if root.childNode(withName: "htBnsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.bonesetStem(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.12, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBnsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBnsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.bonesetLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.27, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBnsBees(on root: SCNNode) {
        if root.childNode(withName: "htBnsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.bonesetBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.34, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBnsDew(on root: SCNNode) {
        if root.childNode(withName: "htBnsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.bonesetDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.13, p.z + -0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBnsGrass(on root: SCNNode) {
        if root.childNode(withName: "htBnsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.bonesetGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.26, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBnsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBnsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.bonesetButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.4, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBnsStone(on root: SCNNode) {
        if root.childNode(withName: "htBnsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.bonesetStone(index: i)
            st.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBnsSoil(on root: SCNNode) {
        if root.childNode(withName: "htBnsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.bonesetSoil()
        so.position = SCNVector3(p.x + -0.35, 0.03, p.z + -0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addBnsCloth(on root: SCNNode) {
        if root.childNode(withName: "htBnsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.bonesetCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + -0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBnsBase(on root: SCNNode) {
        if root.childNode(withName: "htBnsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.bonesetBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + -0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBnsShadow(on root: SCNNode) {
        if root.childNode(withName: "htBnsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBnsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.bonesetShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + -0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBonesetMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
