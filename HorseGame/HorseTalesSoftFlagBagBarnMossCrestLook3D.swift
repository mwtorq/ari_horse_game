import SceneKit
import UIKit

/// Soft HT SoftFlagBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWNBlooms(on: root)
        addIWNStems(on: root)
        addIWNLeaves(on: root)
        addIWNBees(on: root)
        addIWNDew(on: root)
        addIWNGrass(on: root)
        addIWNButterfly(on: root)
        addIWNStone(on: root)
        addIWNSoil(on: root)
        addIWNCloth(on: root)
        addIWNBase(on: root)
        addIWNShadow(on: root)
        polishSoftFlagBagBarnMossCrestMaterials(on: root)
    }

    private static func addIWNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWNStems(on root: SCNNode) {
        if root.childNode(withName: "htIWNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWNBees(on root: SCNNode) {
        if root.childNode(withName: "htIWNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWNDew(on root: SCNNode) {
        if root.childNode(withName: "htIWNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWNGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWNStone(on root: SCNNode) {
        if root.childNode(withName: "htIWNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWNSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlagBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWNCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlagBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWNBase(on root: SCNNode) {
        if root.childNode(withName: "htIWNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlagBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWNShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlagBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
