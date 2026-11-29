import SceneKit
import UIKit

/// Soft HT SoftCoreRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXKBlooms(on: root)
        addJXKStems(on: root)
        addJXKLeaves(on: root)
        addJXKBees(on: root)
        addJXKDew(on: root)
        addJXKGrass(on: root)
        addJXKButterfly(on: root)
        addJXKStone(on: root)
        addJXKSoil(on: root)
        addJXKCloth(on: root)
        addJXKBase(on: root)
        addJXKShadow(on: root)
        polishSoftCoreRedBarnMossCrestMaterials(on: root)
    }

    private static func addJXKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXKStems(on root: SCNNode) {
        if root.childNode(withName: "htJXKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXKBees(on root: SCNNode) {
        if root.childNode(withName: "htJXKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXKDew(on root: SCNNode) {
        if root.childNode(withName: "htJXKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXKStone(on root: SCNNode) {
        if root.childNode(withName: "htJXKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoreRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoreRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXKBase(on root: SCNNode) {
        if root.childNode(withName: "htJXKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoreRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoreRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
