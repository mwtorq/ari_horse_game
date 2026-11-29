import SceneKit
import UIKit

/// Soft HT SoftWalnutGroveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWalnutGroveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALRBlooms(on: root)
        addALRStems(on: root)
        addALRLeaves(on: root)
        addALRBees(on: root)
        addALRDew(on: root)
        addALRGrass(on: root)
        addALRButterfly(on: root)
        addALRStone(on: root)
        addALRSoil(on: root)
        addALRCloth(on: root)
        addALRBase(on: root)
        addALRShadow(on: root)
        polishSoftWalnutGroveMossCrestMaterials(on: root)
    }

    private static func addALRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWalnutGroveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALRStems(on root: SCNNode) {
        if root.childNode(withName: "htALRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWalnutGroveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htALRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWalnutGroveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALRBees(on root: SCNNode) {
        if root.childNode(withName: "htALRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWalnutGroveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALRDew(on root: SCNNode) {
        if root.childNode(withName: "htALRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWalnutGroveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALRGrass(on root: SCNNode) {
        if root.childNode(withName: "htALRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWalnutGroveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWalnutGroveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALRStone(on root: SCNNode) {
        if root.childNode(withName: "htALRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWalnutGroveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALRSoil(on root: SCNNode) {
        if root.childNode(withName: "htALRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWalnutGroveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALRCloth(on root: SCNNode) {
        if root.childNode(withName: "htALRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWalnutGroveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALRBase(on root: SCNNode) {
        if root.childNode(withName: "htALRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWalnutGroveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALRShadow(on root: SCNNode) {
        if root.childNode(withName: "htALRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWalnutGroveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWalnutGroveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
