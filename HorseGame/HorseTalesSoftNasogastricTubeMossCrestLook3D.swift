import SceneKit
import UIKit

/// Soft HT SoftNasogastricTubeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNasogastricTubeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMWBlooms(on: root)
        addCMWStems(on: root)
        addCMWLeaves(on: root)
        addCMWBees(on: root)
        addCMWDew(on: root)
        addCMWGrass(on: root)
        addCMWButterfly(on: root)
        addCMWStone(on: root)
        addCMWSoil(on: root)
        addCMWCloth(on: root)
        addCMWBase(on: root)
        addCMWShadow(on: root)
        polishSoftNasogastricTubeMossCrestMaterials(on: root)
    }

    private static func addCMWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMWBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNasogastricTubeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMWStems(on root: SCNNode) {
        if root.childNode(withName: "htCMWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMWStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNasogastricTubeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMWLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNasogastricTubeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMWBees(on root: SCNNode) {
        if root.childNode(withName: "htCMWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMWBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNasogastricTubeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMWDew(on root: SCNNode) {
        if root.childNode(withName: "htCMWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMWDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNasogastricTubeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMWGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNasogastricTubeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMWButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNasogastricTubeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMWStone(on root: SCNNode) {
        if root.childNode(withName: "htCMWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMWStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNasogastricTubeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMWSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNasogastricTubeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMWCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNasogastricTubeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMWBase(on root: SCNNode) {
        if root.childNode(withName: "htCMWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMWBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNasogastricTubeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMWShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNasogastricTubeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNasogastricTubeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
