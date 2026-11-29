import SceneKit
import UIKit

/// Soft HT SoftBarrelSaddleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarrelSaddleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXRBlooms(on: root)
        addAXRStems(on: root)
        addAXRLeaves(on: root)
        addAXRBees(on: root)
        addAXRDew(on: root)
        addAXRGrass(on: root)
        addAXRButterfly(on: root)
        addAXRStone(on: root)
        addAXRSoil(on: root)
        addAXRCloth(on: root)
        addAXRBase(on: root)
        addAXRShadow(on: root)
        polishSoftBarrelSaddleMossCrestMaterials(on: root)
    }

    private static func addAXRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarrelSaddleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXRStems(on root: SCNNode) {
        if root.childNode(withName: "htAXRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarrelSaddleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarrelSaddleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXRBees(on root: SCNNode) {
        if root.childNode(withName: "htAXRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarrelSaddleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXRDew(on root: SCNNode) {
        if root.childNode(withName: "htAXRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarrelSaddleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXRGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarrelSaddleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarrelSaddleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXRStone(on root: SCNNode) {
        if root.childNode(withName: "htAXRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarrelSaddleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXRSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarrelSaddleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXRCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarrelSaddleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXRBase(on root: SCNNode) {
        if root.childNode(withName: "htAXRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarrelSaddleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXRShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarrelSaddleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarrelSaddleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
