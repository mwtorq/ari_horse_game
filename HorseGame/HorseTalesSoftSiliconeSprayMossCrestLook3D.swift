import SceneKit
import UIKit

/// Soft HT SoftSiliconeSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSiliconeSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFRBlooms(on: root)
        addBFRStems(on: root)
        addBFRLeaves(on: root)
        addBFRBees(on: root)
        addBFRDew(on: root)
        addBFRGrass(on: root)
        addBFRButterfly(on: root)
        addBFRStone(on: root)
        addBFRSoil(on: root)
        addBFRCloth(on: root)
        addBFRBase(on: root)
        addBFRShadow(on: root)
        polishSoftSiliconeSprayMossCrestMaterials(on: root)
    }

    private static func addBFRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSiliconeSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFRStems(on root: SCNNode) {
        if root.childNode(withName: "htBFRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSiliconeSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSiliconeSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFRBees(on root: SCNNode) {
        if root.childNode(withName: "htBFRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSiliconeSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFRDew(on root: SCNNode) {
        if root.childNode(withName: "htBFRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSiliconeSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSiliconeSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSiliconeSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFRStone(on root: SCNNode) {
        if root.childNode(withName: "htBFRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSiliconeSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSiliconeSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSiliconeSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFRBase(on root: SCNNode) {
        if root.childNode(withName: "htBFRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSiliconeSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSiliconeSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSiliconeSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
