import SceneKit
import UIKit

/// Soft HT SoftCoreHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXMBlooms(on: root)
        addJXMStems(on: root)
        addJXMLeaves(on: root)
        addJXMBees(on: root)
        addJXMDew(on: root)
        addJXMGrass(on: root)
        addJXMButterfly(on: root)
        addJXMStone(on: root)
        addJXMSoil(on: root)
        addJXMCloth(on: root)
        addJXMBase(on: root)
        addJXMShadow(on: root)
        polishSoftCoreHookBarnMossCrestMaterials(on: root)
    }

    private static func addJXMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXMStems(on root: SCNNode) {
        if root.childNode(withName: "htJXMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXMBees(on root: SCNNode) {
        if root.childNode(withName: "htJXMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXMDew(on root: SCNNode) {
        if root.childNode(withName: "htJXMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXMStone(on root: SCNNode) {
        if root.childNode(withName: "htJXMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoreHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoreHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXMBase(on root: SCNNode) {
        if root.childNode(withName: "htJXMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoreHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCoreHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
