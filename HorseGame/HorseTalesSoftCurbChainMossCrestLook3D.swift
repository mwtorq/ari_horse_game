import SceneKit
import UIKit

/// Soft HT SoftCurbChainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCurbChainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWDBlooms(on: root)
        addAWDStems(on: root)
        addAWDLeaves(on: root)
        addAWDBees(on: root)
        addAWDDew(on: root)
        addAWDGrass(on: root)
        addAWDButterfly(on: root)
        addAWDStone(on: root)
        addAWDSoil(on: root)
        addAWDCloth(on: root)
        addAWDBase(on: root)
        addAWDShadow(on: root)
        polishSoftCurbChainMossCrestMaterials(on: root)
    }

    private static func addAWDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCurbChainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWDStems(on root: SCNNode) {
        if root.childNode(withName: "htAWDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCurbChainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCurbChainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWDBees(on root: SCNNode) {
        if root.childNode(withName: "htAWDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCurbChainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWDDew(on root: SCNNode) {
        if root.childNode(withName: "htAWDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCurbChainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWDGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCurbChainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCurbChainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWDStone(on root: SCNNode) {
        if root.childNode(withName: "htAWDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCurbChainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWDSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCurbChainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWDCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCurbChainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWDBase(on root: SCNNode) {
        if root.childNode(withName: "htAWDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCurbChainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWDShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCurbChainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCurbChainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
