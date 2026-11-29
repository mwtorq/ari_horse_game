import SceneKit
import UIKit

/// Soft HT SoftSesameRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSesameRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFMBlooms(on: root)
        addAFMStems(on: root)
        addAFMLeaves(on: root)
        addAFMBees(on: root)
        addAFMDew(on: root)
        addAFMGrass(on: root)
        addAFMButterfly(on: root)
        addAFMStone(on: root)
        addAFMSoil(on: root)
        addAFMCloth(on: root)
        addAFMBase(on: root)
        addAFMShadow(on: root)
        polishSoftSesameRowMossCrestMaterials(on: root)
    }

    private static func addAFMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSesameRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFMStems(on root: SCNNode) {
        if root.childNode(withName: "htAFMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSesameRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSesameRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFMBees(on root: SCNNode) {
        if root.childNode(withName: "htAFMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSesameRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFMDew(on root: SCNNode) {
        if root.childNode(withName: "htAFMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSesameRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFMGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSesameRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSesameRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFMStone(on root: SCNNode) {
        if root.childNode(withName: "htAFMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSesameRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFMSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSesameRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFMCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSesameRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFMBase(on root: SCNNode) {
        if root.childNode(withName: "htAFMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSesameRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFMShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSesameRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSesameRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
