import SceneKit
import UIKit

/// Soft HT SoftPodiumBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYXBlooms(on: root)
        addIYXStems(on: root)
        addIYXLeaves(on: root)
        addIYXBees(on: root)
        addIYXDew(on: root)
        addIYXGrass(on: root)
        addIYXButterfly(on: root)
        addIYXStone(on: root)
        addIYXSoil(on: root)
        addIYXCloth(on: root)
        addIYXBase(on: root)
        addIYXShadow(on: root)
        polishSoftPodiumBagBarnMossCrestMaterials(on: root)
    }

    private static func addIYXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYXStems(on root: SCNNode) {
        if root.childNode(withName: "htIYXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYXBees(on root: SCNNode) {
        if root.childNode(withName: "htIYXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYXDew(on root: SCNNode) {
        if root.childNode(withName: "htIYXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYXStone(on root: SCNNode) {
        if root.childNode(withName: "htIYXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPodiumBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPodiumBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYXBase(on root: SCNNode) {
        if root.childNode(withName: "htIYXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPodiumBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPodiumBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
