import SceneKit
import UIKit

/// Soft HT ForgetMeNot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesForgetMeNotLook3D {

    static func applyAll(on root: SCNNode) {
        addFmnBlooms(on: root)
        addFmnStems(on: root)
        addFmnLeaves(on: root)
        addFmnBees(on: root)
        addFmnDew(on: root)
        addFmnGrass(on: root)
        addFmnButterfly(on: root)
        addFmnStone(on: root)
        addFmnSoil(on: root)
        addFmnCloth(on: root)
        addFmnBase(on: root)
        addFmnShadow(on: root)
        polishForgetMeNotMaterials(on: root)
    }

    private static func addFmnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFmnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmnBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.forgetMeNotBloom(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.1, p.z + -0.45 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmnStems(on root: SCNNode) {
        if root.childNode(withName: "htFmnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmnStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.forgetMeNotStem(index: i)
            st.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.05, p.z + -0.45 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFmnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmnLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.forgetMeNotLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6499999999999999 + Float(i) * 0.12, 0.13, p.z + -0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFmnBees(on root: SCNNode) {
        if root.childNode(withName: "htFmnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmnBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.forgetMeNotBee(index: i)
            b.position = SCNVector3(p.x + 0.7999999999999999 + Float(i) * 0.12, 0.18, p.z + -0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmnDew(on root: SCNNode) {
        if root.childNode(withName: "htFmnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmnDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.forgetMeNotDew(index: i)
            d.position = SCNVector3(p.x + 0.75 + Float(i) * 0.08, 0.06, p.z + -0.4)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFmnGrass(on root: SCNNode) {
        if root.childNode(withName: "htFmnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmnGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.forgetMeNotGrass(index: i)
            g.position = SCNVector3(p.x + 0.6 + Float(i) * 0.1, 0.12000000000000001, p.z + -0.55)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFmnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFmnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmnButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.forgetMeNotButterfly(index: i)
            b.position = SCNVector3(p.x + 0.85 + Float(i) * 0.2, 0.24, p.z + -0.30000000000000004)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmnStone(on root: SCNNode) {
        if root.childNode(withName: "htFmnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmnStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.forgetMeNotStone(index: i)
            st.position = SCNVector3(p.x + 0.5499999999999999 + Float(i) * 0.18, 0.05, p.z + -0.30000000000000004)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmnSoil(on root: SCNNode) {
        if root.childNode(withName: "htFmnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmnSoil"
        let p = WorldCoords3D.place(.lawn)
        let so = GeometryKit3D.forgetMeNotSoil()
        so.position = SCNVector3(p.x + 0.85, 0.03, p.z + -0.4)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addFmnCloth(on root: SCNNode) {
        if root.childNode(withName: "htFmnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmnCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.forgetMeNotCloth()
        c.position = SCNVector3(p.x + 0.85, 0.04, p.z + -0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addFmnBase(on root: SCNNode) {
        if root.childNode(withName: "htFmnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmnBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.forgetMeNotBase()
        b.position = SCNVector3(p.x + 0.85, 0.01, p.z + -0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addFmnShadow(on root: SCNNode) {
        if root.childNode(withName: "htFmnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmnShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.forgetMeNotShadow()
        sh.position = SCNVector3(p.x + 0.85, 0.005, p.z + -0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishForgetMeNotMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
