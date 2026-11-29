import SceneKit
import UIKit

/// Soft HT SoftPodiumSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZHBlooms(on: root)
        addIZHStems(on: root)
        addIZHLeaves(on: root)
        addIZHBees(on: root)
        addIZHDew(on: root)
        addIZHGrass(on: root)
        addIZHButterfly(on: root)
        addIZHStone(on: root)
        addIZHSoil(on: root)
        addIZHCloth(on: root)
        addIZHBase(on: root)
        addIZHShadow(on: root)
        polishSoftPodiumSignBarnMossCrestMaterials(on: root)
    }

    private static func addIZHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZHStems(on root: SCNNode) {
        if root.childNode(withName: "htIZHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZHBees(on root: SCNNode) {
        if root.childNode(withName: "htIZHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZHDew(on root: SCNNode) {
        if root.childNode(withName: "htIZHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZHStone(on root: SCNNode) {
        if root.childNode(withName: "htIZHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPodiumSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPodiumSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZHBase(on root: SCNNode) {
        if root.childNode(withName: "htIZHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPodiumSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPodiumSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
