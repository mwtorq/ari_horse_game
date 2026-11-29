import SceneKit
import UIKit

/// Soft HT SoftShieldLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPBBlooms(on: root)
        addJPBStems(on: root)
        addJPBLeaves(on: root)
        addJPBBees(on: root)
        addJPBDew(on: root)
        addJPBGrass(on: root)
        addJPBButterfly(on: root)
        addJPBStone(on: root)
        addJPBSoil(on: root)
        addJPBCloth(on: root)
        addJPBBase(on: root)
        addJPBShadow(on: root)
        polishSoftShieldLabelMossCrestMaterials(on: root)
    }

    private static func addJPBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPBStems(on root: SCNNode) {
        if root.childNode(withName: "htJPBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPBBees(on root: SCNNode) {
        if root.childNode(withName: "htJPBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPBDew(on root: SCNNode) {
        if root.childNode(withName: "htJPBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPBStone(on root: SCNNode) {
        if root.childNode(withName: "htJPBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPBBase(on root: SCNNode) {
        if root.childNode(withName: "htJPBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
