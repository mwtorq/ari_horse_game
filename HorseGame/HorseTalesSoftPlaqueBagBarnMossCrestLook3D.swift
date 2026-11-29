import SceneKit
import UIKit

/// Soft HT SoftPlaqueBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXRBlooms(on: root)
        addIXRStems(on: root)
        addIXRLeaves(on: root)
        addIXRBees(on: root)
        addIXRDew(on: root)
        addIXRGrass(on: root)
        addIXRButterfly(on: root)
        addIXRStone(on: root)
        addIXRSoil(on: root)
        addIXRCloth(on: root)
        addIXRBase(on: root)
        addIXRShadow(on: root)
        polishSoftPlaqueBagBarnMossCrestMaterials(on: root)
    }

    private static func addIXRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXRStems(on root: SCNNode) {
        if root.childNode(withName: "htIXRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXRBees(on root: SCNNode) {
        if root.childNode(withName: "htIXRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXRDew(on root: SCNNode) {
        if root.childNode(withName: "htIXRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXRGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXRStone(on root: SCNNode) {
        if root.childNode(withName: "htIXRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXRSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPlaqueBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXRCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPlaqueBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXRBase(on root: SCNNode) {
        if root.childNode(withName: "htIXRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPlaqueBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXRShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPlaqueBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
