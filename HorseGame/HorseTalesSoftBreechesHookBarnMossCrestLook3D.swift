import SceneKit
import UIKit

/// Soft HT SoftBreechesHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHSBlooms(on: root)
        addIHSStems(on: root)
        addIHSLeaves(on: root)
        addIHSBees(on: root)
        addIHSDew(on: root)
        addIHSGrass(on: root)
        addIHSButterfly(on: root)
        addIHSStone(on: root)
        addIHSSoil(on: root)
        addIHSCloth(on: root)
        addIHSBase(on: root)
        addIHSShadow(on: root)
        polishSoftBreechesHookBarnMossCrestMaterials(on: root)
    }

    private static func addIHSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHSStems(on root: SCNNode) {
        if root.childNode(withName: "htIHSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHSBees(on root: SCNNode) {
        if root.childNode(withName: "htIHSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHSDew(on root: SCNNode) {
        if root.childNode(withName: "htIHSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHSGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHSStone(on root: SCNNode) {
        if root.childNode(withName: "htIHSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHSSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreechesHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHSCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreechesHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHSBase(on root: SCNNode) {
        if root.childNode(withName: "htIHSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreechesHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHSShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreechesHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
