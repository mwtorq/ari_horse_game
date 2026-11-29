import SceneKit
import UIKit

/// Soft HT SoftGloveHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIDZBlooms(on: root)
        addIDZStems(on: root)
        addIDZLeaves(on: root)
        addIDZBees(on: root)
        addIDZDew(on: root)
        addIDZGrass(on: root)
        addIDZButterfly(on: root)
        addIDZStone(on: root)
        addIDZSoil(on: root)
        addIDZCloth(on: root)
        addIDZBase(on: root)
        addIDZShadow(on: root)
        polishSoftGloveHookBarnMossCrestMaterials(on: root)
    }

    private static func addIDZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIDZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDZStems(on root: SCNNode) {
        if root.childNode(withName: "htIDZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIDZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIDZBees(on root: SCNNode) {
        if root.childNode(withName: "htIDZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDZDew(on root: SCNNode) {
        if root.childNode(withName: "htIDZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIDZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIDZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIDZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIDZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIDZStone(on root: SCNNode) {
        if root.childNode(withName: "htIDZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIDZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIDZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGloveHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIDZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGloveHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDZBase(on root: SCNNode) {
        if root.childNode(withName: "htIDZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGloveHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIDZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIDZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIDZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGloveHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
