import SceneKit
import UIKit

/// Soft HT SoftPodiumSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZDBlooms(on: root)
        addIZDStems(on: root)
        addIZDLeaves(on: root)
        addIZDBees(on: root)
        addIZDDew(on: root)
        addIZDGrass(on: root)
        addIZDButterfly(on: root)
        addIZDStone(on: root)
        addIZDSoil(on: root)
        addIZDCloth(on: root)
        addIZDBase(on: root)
        addIZDShadow(on: root)
        polishSoftPodiumSizeBarnMossCrestMaterials(on: root)
    }

    private static func addIZDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZDStems(on root: SCNNode) {
        if root.childNode(withName: "htIZDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZDBees(on root: SCNNode) {
        if root.childNode(withName: "htIZDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZDDew(on root: SCNNode) {
        if root.childNode(withName: "htIZDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZDGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZDStone(on root: SCNNode) {
        if root.childNode(withName: "htIZDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZDSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPodiumSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZDCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPodiumSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZDBase(on root: SCNNode) {
        if root.childNode(withName: "htIZDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPodiumSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZDShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPodiumSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
