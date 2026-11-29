import SceneKit
import UIKit

/// Soft HT SoftFlagPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWWBlooms(on: root)
        addIWWStems(on: root)
        addIWWLeaves(on: root)
        addIWWBees(on: root)
        addIWWDew(on: root)
        addIWWGrass(on: root)
        addIWWButterfly(on: root)
        addIWWStone(on: root)
        addIWWSoil(on: root)
        addIWWCloth(on: root)
        addIWWBase(on: root)
        addIWWShadow(on: root)
        polishSoftFlagPegBarnMossCrestMaterials(on: root)
    }

    private static func addIWWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWWStems(on root: SCNNode) {
        if root.childNode(withName: "htIWWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWWBees(on root: SCNNode) {
        if root.childNode(withName: "htIWWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWWDew(on root: SCNNode) {
        if root.childNode(withName: "htIWWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWWStone(on root: SCNNode) {
        if root.childNode(withName: "htIWWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlagPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlagPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWWBase(on root: SCNNode) {
        if root.childNode(withName: "htIWWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlagPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlagPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
