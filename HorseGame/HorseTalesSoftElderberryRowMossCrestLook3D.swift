import SceneKit
import UIKit

/// Soft HT SoftElderberryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElderberryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKRBlooms(on: root)
        addAKRStems(on: root)
        addAKRLeaves(on: root)
        addAKRBees(on: root)
        addAKRDew(on: root)
        addAKRGrass(on: root)
        addAKRButterfly(on: root)
        addAKRStone(on: root)
        addAKRSoil(on: root)
        addAKRCloth(on: root)
        addAKRBase(on: root)
        addAKRShadow(on: root)
        polishSoftElderberryRowMossCrestMaterials(on: root)
    }

    private static func addAKRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKRBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softElderberryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKRStems(on root: SCNNode) {
        if root.childNode(withName: "htAKRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKRStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softElderberryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKRLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softElderberryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKRBees(on root: SCNNode) {
        if root.childNode(withName: "htAKRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKRBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softElderberryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKRDew(on root: SCNNode) {
        if root.childNode(withName: "htAKRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKRDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softElderberryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKRGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKRGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softElderberryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKRButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softElderberryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKRStone(on root: SCNNode) {
        if root.childNode(withName: "htAKRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKRStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softElderberryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKRSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKRSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softElderberryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKRCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKRCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softElderberryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKRBase(on root: SCNNode) {
        if root.childNode(withName: "htAKRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKRBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softElderberryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKRShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKRShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softElderberryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElderberryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
