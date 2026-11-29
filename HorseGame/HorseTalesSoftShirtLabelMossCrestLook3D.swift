import SceneKit
import UIKit

/// Soft HT SoftShirtLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKKBlooms(on: root)
        addIKKStems(on: root)
        addIKKLeaves(on: root)
        addIKKBees(on: root)
        addIKKDew(on: root)
        addIKKGrass(on: root)
        addIKKButterfly(on: root)
        addIKKStone(on: root)
        addIKKSoil(on: root)
        addIKKCloth(on: root)
        addIKKBase(on: root)
        addIKKShadow(on: root)
        polishSoftShirtLabelMossCrestMaterials(on: root)
    }

    private static func addIKKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKKStems(on root: SCNNode) {
        if root.childNode(withName: "htIKKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKKBees(on root: SCNNode) {
        if root.childNode(withName: "htIKKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKKDew(on root: SCNNode) {
        if root.childNode(withName: "htIKKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKKStone(on root: SCNNode) {
        if root.childNode(withName: "htIKKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShirtLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShirtLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKKBase(on root: SCNNode) {
        if root.childNode(withName: "htIKKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShirtLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShirtLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
