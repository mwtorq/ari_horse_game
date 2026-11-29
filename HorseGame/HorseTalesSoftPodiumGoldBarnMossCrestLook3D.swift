import SceneKit
import UIKit

/// Soft HT SoftPodiumGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYQBlooms(on: root)
        addIYQStems(on: root)
        addIYQLeaves(on: root)
        addIYQBees(on: root)
        addIYQDew(on: root)
        addIYQGrass(on: root)
        addIYQButterfly(on: root)
        addIYQStone(on: root)
        addIYQSoil(on: root)
        addIYQCloth(on: root)
        addIYQBase(on: root)
        addIYQShadow(on: root)
        polishSoftPodiumGoldBarnMossCrestMaterials(on: root)
    }

    private static func addIYQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYQStems(on root: SCNNode) {
        if root.childNode(withName: "htIYQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYQBees(on root: SCNNode) {
        if root.childNode(withName: "htIYQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYQDew(on root: SCNNode) {
        if root.childNode(withName: "htIYQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYQStone(on root: SCNNode) {
        if root.childNode(withName: "htIYQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPodiumGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPodiumGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYQBase(on root: SCNNode) {
        if root.childNode(withName: "htIYQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPodiumGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPodiumGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
