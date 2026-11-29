import SceneKit
import UIKit

/// Soft HT SoftBitMullenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitMullenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZBBlooms(on: root)
        addHZBStems(on: root)
        addHZBLeaves(on: root)
        addHZBBees(on: root)
        addHZBDew(on: root)
        addHZBGrass(on: root)
        addHZBButterfly(on: root)
        addHZBStone(on: root)
        addHZBSoil(on: root)
        addHZBCloth(on: root)
        addHZBBase(on: root)
        addHZBShadow(on: root)
        polishSoftBitMullenMossCrestMaterials(on: root)
    }

    private static func addHZBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitMullenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZBStems(on root: SCNNode) {
        if root.childNode(withName: "htHZBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitMullenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitMullenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZBBees(on root: SCNNode) {
        if root.childNode(withName: "htHZBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitMullenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZBDew(on root: SCNNode) {
        if root.childNode(withName: "htHZBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitMullenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitMullenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitMullenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZBStone(on root: SCNNode) {
        if root.childNode(withName: "htHZBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitMullenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBitMullenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBitMullenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZBBase(on root: SCNNode) {
        if root.childNode(withName: "htHZBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBitMullenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBitMullenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitMullenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
