import SceneKit
import UIKit

/// Soft HT SoftPodiumTopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumTopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZQBlooms(on: root)
        addIZQStems(on: root)
        addIZQLeaves(on: root)
        addIZQBees(on: root)
        addIZQDew(on: root)
        addIZQGrass(on: root)
        addIZQButterfly(on: root)
        addIZQStone(on: root)
        addIZQSoil(on: root)
        addIZQCloth(on: root)
        addIZQBase(on: root)
        addIZQShadow(on: root)
        polishSoftPodiumTopBarnMossCrestMaterials(on: root)
    }

    private static func addIZQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumTopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZQStems(on root: SCNNode) {
        if root.childNode(withName: "htIZQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumTopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumTopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZQBees(on root: SCNNode) {
        if root.childNode(withName: "htIZQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumTopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZQDew(on root: SCNNode) {
        if root.childNode(withName: "htIZQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumTopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumTopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumTopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZQStone(on root: SCNNode) {
        if root.childNode(withName: "htIZQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumTopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPodiumTopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPodiumTopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZQBase(on root: SCNNode) {
        if root.childNode(withName: "htIZQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPodiumTopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPodiumTopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumTopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
