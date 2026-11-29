import SceneKit
import UIKit

/// Soft HT SoftFlagHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWMBlooms(on: root)
        addIWMStems(on: root)
        addIWMLeaves(on: root)
        addIWMBees(on: root)
        addIWMDew(on: root)
        addIWMGrass(on: root)
        addIWMButterfly(on: root)
        addIWMStone(on: root)
        addIWMSoil(on: root)
        addIWMCloth(on: root)
        addIWMBase(on: root)
        addIWMShadow(on: root)
        polishSoftFlagHookBarnMossCrestMaterials(on: root)
    }

    private static func addIWMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWMStems(on root: SCNNode) {
        if root.childNode(withName: "htIWMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWMBees(on root: SCNNode) {
        if root.childNode(withName: "htIWMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWMDew(on root: SCNNode) {
        if root.childNode(withName: "htIWMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWMStone(on root: SCNNode) {
        if root.childNode(withName: "htIWMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlagHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlagHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWMBase(on root: SCNNode) {
        if root.childNode(withName: "htIWMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlagHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlagHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
