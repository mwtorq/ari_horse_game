import SceneKit
import UIKit

/// Soft HT SoftWashRackConditionMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackConditionMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGBBlooms(on: root)
        addHGBStems(on: root)
        addHGBLeaves(on: root)
        addHGBBees(on: root)
        addHGBDew(on: root)
        addHGBGrass(on: root)
        addHGBButterfly(on: root)
        addHGBStone(on: root)
        addHGBSoil(on: root)
        addHGBCloth(on: root)
        addHGBBase(on: root)
        addHGBShadow(on: root)
        polishSoftWashRackConditionMossCrestMaterials(on: root)
    }

    private static func addHGBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackConditionMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGBStems(on root: SCNNode) {
        if root.childNode(withName: "htHGBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackConditionMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackConditionMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGBBees(on root: SCNNode) {
        if root.childNode(withName: "htHGBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackConditionMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGBDew(on root: SCNNode) {
        if root.childNode(withName: "htHGBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackConditionMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackConditionMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackConditionMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGBStone(on root: SCNNode) {
        if root.childNode(withName: "htHGBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackConditionMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWashRackConditionMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWashRackConditionMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGBBase(on root: SCNNode) {
        if root.childNode(withName: "htHGBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWashRackConditionMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWashRackConditionMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackConditionMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
