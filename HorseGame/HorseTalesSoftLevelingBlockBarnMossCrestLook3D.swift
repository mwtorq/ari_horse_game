import SceneKit
import UIKit

/// Soft HT SoftLevelingBlockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLevelingBlockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVDBlooms(on: root)
        addFVDStems(on: root)
        addFVDLeaves(on: root)
        addFVDBees(on: root)
        addFVDDew(on: root)
        addFVDGrass(on: root)
        addFVDButterfly(on: root)
        addFVDStone(on: root)
        addFVDSoil(on: root)
        addFVDCloth(on: root)
        addFVDBase(on: root)
        addFVDShadow(on: root)
        polishSoftLevelingBlockBarnMossCrestMaterials(on: root)
    }

    private static func addFVDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLevelingBlockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVDStems(on root: SCNNode) {
        if root.childNode(withName: "htFVDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLevelingBlockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLevelingBlockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVDBees(on root: SCNNode) {
        if root.childNode(withName: "htFVDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLevelingBlockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVDDew(on root: SCNNode) {
        if root.childNode(withName: "htFVDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLevelingBlockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLevelingBlockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLevelingBlockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVDStone(on root: SCNNode) {
        if root.childNode(withName: "htFVDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLevelingBlockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLevelingBlockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLevelingBlockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVDBase(on root: SCNNode) {
        if root.childNode(withName: "htFVDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLevelingBlockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLevelingBlockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLevelingBlockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
