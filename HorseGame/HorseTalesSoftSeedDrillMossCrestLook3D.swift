import SceneKit
import UIKit

/// Soft HT SoftSeedDrillMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeedDrillMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCAMBlooms(on: root)
        addCAMStems(on: root)
        addCAMLeaves(on: root)
        addCAMBees(on: root)
        addCAMDew(on: root)
        addCAMGrass(on: root)
        addCAMButterfly(on: root)
        addCAMStone(on: root)
        addCAMSoil(on: root)
        addCAMCloth(on: root)
        addCAMBase(on: root)
        addCAMShadow(on: root)
        polishSoftSeedDrillMossCrestMaterials(on: root)
    }

    private static func addCAMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCAMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAMBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeedDrillMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAMStems(on root: SCNNode) {
        if root.childNode(withName: "htCAMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAMStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeedDrillMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCAMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAMLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeedDrillMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCAMBees(on root: SCNNode) {
        if root.childNode(withName: "htCAMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAMBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeedDrillMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAMDew(on root: SCNNode) {
        if root.childNode(withName: "htCAMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAMDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeedDrillMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCAMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCAMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAMGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeedDrillMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCAMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCAMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAMButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeedDrillMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAMStone(on root: SCNNode) {
        if root.childNode(withName: "htCAMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAMStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeedDrillMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCAMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAMSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeedDrillMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCAMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAMCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeedDrillMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAMBase(on root: SCNNode) {
        if root.childNode(withName: "htCAMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAMBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeedDrillMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCAMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAMShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeedDrillMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeedDrillMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
