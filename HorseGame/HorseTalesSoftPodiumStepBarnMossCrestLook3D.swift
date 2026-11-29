import SceneKit
import UIKit

/// Soft HT SoftPodiumStepBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumStepBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZNBlooms(on: root)
        addIZNStems(on: root)
        addIZNLeaves(on: root)
        addIZNBees(on: root)
        addIZNDew(on: root)
        addIZNGrass(on: root)
        addIZNButterfly(on: root)
        addIZNStone(on: root)
        addIZNSoil(on: root)
        addIZNCloth(on: root)
        addIZNBase(on: root)
        addIZNShadow(on: root)
        polishSoftPodiumStepBarnMossCrestMaterials(on: root)
    }

    private static func addIZNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumStepBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZNStems(on root: SCNNode) {
        if root.childNode(withName: "htIZNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumStepBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumStepBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZNBees(on root: SCNNode) {
        if root.childNode(withName: "htIZNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumStepBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZNDew(on root: SCNNode) {
        if root.childNode(withName: "htIZNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumStepBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZNGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumStepBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumStepBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZNStone(on root: SCNNode) {
        if root.childNode(withName: "htIZNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumStepBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZNSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPodiumStepBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZNCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPodiumStepBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZNBase(on root: SCNNode) {
        if root.childNode(withName: "htIZNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPodiumStepBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZNShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPodiumStepBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumStepBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
