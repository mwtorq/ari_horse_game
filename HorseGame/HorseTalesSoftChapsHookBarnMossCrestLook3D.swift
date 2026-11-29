import SceneKit
import UIKit

/// Soft HT SoftChapsHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGMBlooms(on: root)
        addIGMStems(on: root)
        addIGMLeaves(on: root)
        addIGMBees(on: root)
        addIGMDew(on: root)
        addIGMGrass(on: root)
        addIGMButterfly(on: root)
        addIGMStone(on: root)
        addIGMSoil(on: root)
        addIGMCloth(on: root)
        addIGMBase(on: root)
        addIGMShadow(on: root)
        polishSoftChapsHookBarnMossCrestMaterials(on: root)
    }

    private static func addIGMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGMStems(on root: SCNNode) {
        if root.childNode(withName: "htIGMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGMBees(on root: SCNNode) {
        if root.childNode(withName: "htIGMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGMDew(on root: SCNNode) {
        if root.childNode(withName: "htIGMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGMStone(on root: SCNNode) {
        if root.childNode(withName: "htIGMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChapsHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChapsHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGMBase(on root: SCNNode) {
        if root.childNode(withName: "htIGMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChapsHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChapsHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
