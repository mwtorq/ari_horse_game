import SceneKit
import UIKit

/// Soft HT SoftPodiumHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYWBlooms(on: root)
        addIYWStems(on: root)
        addIYWLeaves(on: root)
        addIYWBees(on: root)
        addIYWDew(on: root)
        addIYWGrass(on: root)
        addIYWButterfly(on: root)
        addIYWStone(on: root)
        addIYWSoil(on: root)
        addIYWCloth(on: root)
        addIYWBase(on: root)
        addIYWShadow(on: root)
        polishSoftPodiumHookBarnMossCrestMaterials(on: root)
    }

    private static func addIYWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYWStems(on root: SCNNode) {
        if root.childNode(withName: "htIYWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYWBees(on root: SCNNode) {
        if root.childNode(withName: "htIYWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYWDew(on root: SCNNode) {
        if root.childNode(withName: "htIYWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYWStone(on root: SCNNode) {
        if root.childNode(withName: "htIYWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPodiumHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPodiumHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYWBase(on root: SCNNode) {
        if root.childNode(withName: "htIYWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPodiumHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPodiumHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
