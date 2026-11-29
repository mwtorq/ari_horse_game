import SceneKit
import UIKit

/// Soft HT SoftBridleChainMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleChainMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOBBlooms(on: root)
        addHOBStems(on: root)
        addHOBLeaves(on: root)
        addHOBBees(on: root)
        addHOBDew(on: root)
        addHOBGrass(on: root)
        addHOBButterfly(on: root)
        addHOBStone(on: root)
        addHOBSoil(on: root)
        addHOBCloth(on: root)
        addHOBBase(on: root)
        addHOBShadow(on: root)
        polishSoftBridleChainMossCrestMaterials(on: root)
    }

    private static func addHOBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleChainMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOBStems(on root: SCNNode) {
        if root.childNode(withName: "htHOBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleChainMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleChainMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOBBees(on root: SCNNode) {
        if root.childNode(withName: "htHOBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleChainMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOBDew(on root: SCNNode) {
        if root.childNode(withName: "htHOBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleChainMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleChainMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleChainMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOBStone(on root: SCNNode) {
        if root.childNode(withName: "htHOBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleChainMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHOBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBridleChainMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHOBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBridleChainMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOBBase(on root: SCNNode) {
        if root.childNode(withName: "htHOBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBridleChainMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBridleChainMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleChainMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
