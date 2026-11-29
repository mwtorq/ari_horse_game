import SceneKit
import UIKit

/// Soft HT SoftAcerolaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAcerolaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANMBlooms(on: root)
        addANMStems(on: root)
        addANMLeaves(on: root)
        addANMBees(on: root)
        addANMDew(on: root)
        addANMGrass(on: root)
        addANMButterfly(on: root)
        addANMStone(on: root)
        addANMSoil(on: root)
        addANMCloth(on: root)
        addANMBase(on: root)
        addANMShadow(on: root)
        polishSoftAcerolaRowMossCrestMaterials(on: root)
    }

    private static func addANMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAcerolaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANMStems(on root: SCNNode) {
        if root.childNode(withName: "htANMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAcerolaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAcerolaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANMBees(on root: SCNNode) {
        if root.childNode(withName: "htANMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAcerolaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANMDew(on root: SCNNode) {
        if root.childNode(withName: "htANMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAcerolaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANMGrass(on root: SCNNode) {
        if root.childNode(withName: "htANMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAcerolaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAcerolaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANMStone(on root: SCNNode) {
        if root.childNode(withName: "htANMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAcerolaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANMSoil(on root: SCNNode) {
        if root.childNode(withName: "htANMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAcerolaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANMCloth(on root: SCNNode) {
        if root.childNode(withName: "htANMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAcerolaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANMBase(on root: SCNNode) {
        if root.childNode(withName: "htANMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAcerolaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANMShadow(on root: SCNNode) {
        if root.childNode(withName: "htANMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAcerolaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAcerolaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
