import SceneKit
import UIKit

/// Soft HT SoftFlyMaskBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlyMaskBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGKBlooms(on: root)
        addFGKStems(on: root)
        addFGKLeaves(on: root)
        addFGKBees(on: root)
        addFGKDew(on: root)
        addFGKGrass(on: root)
        addFGKButterfly(on: root)
        addFGKStone(on: root)
        addFGKSoil(on: root)
        addFGKCloth(on: root)
        addFGKBase(on: root)
        addFGKShadow(on: root)
        polishSoftFlyMaskBarnMossCrestMaterials(on: root)
    }

    private static func addFGKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlyMaskBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGKStems(on root: SCNNode) {
        if root.childNode(withName: "htFGKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlyMaskBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlyMaskBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGKBees(on root: SCNNode) {
        if root.childNode(withName: "htFGKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlyMaskBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGKDew(on root: SCNNode) {
        if root.childNode(withName: "htFGKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlyMaskBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlyMaskBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlyMaskBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGKStone(on root: SCNNode) {
        if root.childNode(withName: "htFGKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlyMaskBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlyMaskBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlyMaskBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGKBase(on root: SCNNode) {
        if root.childNode(withName: "htFGKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlyMaskBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFlyMaskBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlyMaskBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
