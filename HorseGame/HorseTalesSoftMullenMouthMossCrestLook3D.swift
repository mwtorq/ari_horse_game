import SceneKit
import UIKit

/// Soft HT SoftMullenMouthMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMullenMouthMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXBBlooms(on: root)
        addAXBStems(on: root)
        addAXBLeaves(on: root)
        addAXBBees(on: root)
        addAXBDew(on: root)
        addAXBGrass(on: root)
        addAXBButterfly(on: root)
        addAXBStone(on: root)
        addAXBSoil(on: root)
        addAXBCloth(on: root)
        addAXBBase(on: root)
        addAXBShadow(on: root)
        polishSoftMullenMouthMossCrestMaterials(on: root)
    }

    private static func addAXBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMullenMouthMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXBStems(on root: SCNNode) {
        if root.childNode(withName: "htAXBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMullenMouthMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMullenMouthMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXBBees(on root: SCNNode) {
        if root.childNode(withName: "htAXBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMullenMouthMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXBDew(on root: SCNNode) {
        if root.childNode(withName: "htAXBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMullenMouthMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXBGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMullenMouthMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMullenMouthMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXBStone(on root: SCNNode) {
        if root.childNode(withName: "htAXBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMullenMouthMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXBSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMullenMouthMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXBCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMullenMouthMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXBBase(on root: SCNNode) {
        if root.childNode(withName: "htAXBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMullenMouthMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXBShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMullenMouthMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMullenMouthMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
