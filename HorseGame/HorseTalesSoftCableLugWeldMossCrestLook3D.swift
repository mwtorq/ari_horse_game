import SceneKit
import UIKit

/// Soft HT SoftCableLugWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCableLugWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIKBlooms(on: root)
        addEIKStems(on: root)
        addEIKLeaves(on: root)
        addEIKBees(on: root)
        addEIKDew(on: root)
        addEIKGrass(on: root)
        addEIKButterfly(on: root)
        addEIKStone(on: root)
        addEIKSoil(on: root)
        addEIKCloth(on: root)
        addEIKBase(on: root)
        addEIKShadow(on: root)
        polishSoftCableLugWeldMossCrestMaterials(on: root)
    }

    private static func addEIKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCableLugWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIKStems(on root: SCNNode) {
        if root.childNode(withName: "htEIKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCableLugWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCableLugWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIKBees(on root: SCNNode) {
        if root.childNode(withName: "htEIKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCableLugWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIKDew(on root: SCNNode) {
        if root.childNode(withName: "htEIKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCableLugWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIKGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCableLugWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCableLugWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIKStone(on root: SCNNode) {
        if root.childNode(withName: "htEIKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCableLugWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIKSoil(on root: SCNNode) {
        if root.childNode(withName: "htEIKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCableLugWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIKCloth(on root: SCNNode) {
        if root.childNode(withName: "htEIKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCableLugWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIKBase(on root: SCNNode) {
        if root.childNode(withName: "htEIKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCableLugWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIKShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCableLugWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCableLugWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
