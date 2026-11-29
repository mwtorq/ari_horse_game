import SceneKit
import UIKit

/// Soft HT SoftNeedleHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCKBlooms(on: root)
        addKCKStems(on: root)
        addKCKLeaves(on: root)
        addKCKBees(on: root)
        addKCKDew(on: root)
        addKCKGrass(on: root)
        addKCKButterfly(on: root)
        addKCKStone(on: root)
        addKCKSoil(on: root)
        addKCKCloth(on: root)
        addKCKBase(on: root)
        addKCKShadow(on: root)
        polishSoftNeedleHookBarnMossCrestMaterials(on: root)
    }

    private static func addKCKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCKStems(on root: SCNNode) {
        if root.childNode(withName: "htKCKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCKBees(on root: SCNNode) {
        if root.childNode(withName: "htKCKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCKDew(on root: SCNNode) {
        if root.childNode(withName: "htKCKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCKGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCKStone(on root: SCNNode) {
        if root.childNode(withName: "htKCKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCKSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeedleHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCKCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeedleHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCKBase(on root: SCNNode) {
        if root.childNode(withName: "htKCKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeedleHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCKShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeedleHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
