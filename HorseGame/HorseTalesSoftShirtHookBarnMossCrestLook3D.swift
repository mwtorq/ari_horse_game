import SceneKit
import UIKit

/// Soft HT SoftShirtHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKEBlooms(on: root)
        addIKEStems(on: root)
        addIKELeaves(on: root)
        addIKEBees(on: root)
        addIKEDew(on: root)
        addIKEGrass(on: root)
        addIKEButterfly(on: root)
        addIKEStone(on: root)
        addIKESoil(on: root)
        addIKECloth(on: root)
        addIKEBase(on: root)
        addIKEShadow(on: root)
        polishSoftShirtHookBarnMossCrestMaterials(on: root)
    }

    private static func addIKEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKEStems(on root: SCNNode) {
        if root.childNode(withName: "htIKEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKEBees(on root: SCNNode) {
        if root.childNode(withName: "htIKEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKEDew(on root: SCNNode) {
        if root.childNode(withName: "htIKEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKEStone(on root: SCNNode) {
        if root.childNode(withName: "htIKEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKESoil(on root: SCNNode) {
        if root.childNode(withName: "htIKESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShirtHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKECloth(on root: SCNNode) {
        if root.childNode(withName: "htIKECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShirtHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKEBase(on root: SCNNode) {
        if root.childNode(withName: "htIKEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShirtHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShirtHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
