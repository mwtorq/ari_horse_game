import SceneKit
import UIKit

/// Soft HT SoftRollClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTKBlooms(on: root)
        addJTKStems(on: root)
        addJTKLeaves(on: root)
        addJTKBees(on: root)
        addJTKDew(on: root)
        addJTKGrass(on: root)
        addJTKButterfly(on: root)
        addJTKStone(on: root)
        addJTKSoil(on: root)
        addJTKCloth(on: root)
        addJTKBase(on: root)
        addJTKShadow(on: root)
        polishSoftRollClipBarnMossCrestMaterials(on: root)
    }

    private static func addJTKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTKStems(on root: SCNNode) {
        if root.childNode(withName: "htJTKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTKBees(on root: SCNNode) {
        if root.childNode(withName: "htJTKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTKDew(on root: SCNNode) {
        if root.childNode(withName: "htJTKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTKStone(on root: SCNNode) {
        if root.childNode(withName: "htJTKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTKBase(on root: SCNNode) {
        if root.childNode(withName: "htJTKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
