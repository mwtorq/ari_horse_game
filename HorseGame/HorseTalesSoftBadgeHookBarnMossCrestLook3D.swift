import SceneKit
import UIKit

/// Soft HT SoftBadgeHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMKBlooms(on: root)
        addJMKStems(on: root)
        addJMKLeaves(on: root)
        addJMKBees(on: root)
        addJMKDew(on: root)
        addJMKGrass(on: root)
        addJMKButterfly(on: root)
        addJMKStone(on: root)
        addJMKSoil(on: root)
        addJMKCloth(on: root)
        addJMKBase(on: root)
        addJMKShadow(on: root)
        polishSoftBadgeHookBarnMossCrestMaterials(on: root)
    }

    private static func addJMKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMKStems(on root: SCNNode) {
        if root.childNode(withName: "htJMKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMKBees(on root: SCNNode) {
        if root.childNode(withName: "htJMKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMKDew(on root: SCNNode) {
        if root.childNode(withName: "htJMKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMKStone(on root: SCNNode) {
        if root.childNode(withName: "htJMKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBadgeHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBadgeHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMKBase(on root: SCNNode) {
        if root.childNode(withName: "htJMKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBadgeHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBadgeHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
