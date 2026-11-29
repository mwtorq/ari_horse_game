import SceneKit
import UIKit

/// Soft HT SoftSilverSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSilverSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCRBlooms(on: root)
        addBCRStems(on: root)
        addBCRLeaves(on: root)
        addBCRBees(on: root)
        addBCRDew(on: root)
        addBCRGrass(on: root)
        addBCRButterfly(on: root)
        addBCRStone(on: root)
        addBCRSoil(on: root)
        addBCRCloth(on: root)
        addBCRBase(on: root)
        addBCRShadow(on: root)
        polishSoftSilverSprayMossCrestMaterials(on: root)
    }

    private static func addBCRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSilverSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCRStems(on root: SCNNode) {
        if root.childNode(withName: "htBCRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSilverSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSilverSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCRBees(on root: SCNNode) {
        if root.childNode(withName: "htBCRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSilverSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCRDew(on root: SCNNode) {
        if root.childNode(withName: "htBCRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSilverSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSilverSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSilverSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCRStone(on root: SCNNode) {
        if root.childNode(withName: "htBCRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSilverSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSilverSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSilverSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCRBase(on root: SCNNode) {
        if root.childNode(withName: "htBCRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSilverSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSilverSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSilverSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
