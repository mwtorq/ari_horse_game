import SceneKit
import UIKit

/// Soft HT SoftRouterPlaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRouterPlaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCKBlooms(on: root)
        addDCKStems(on: root)
        addDCKLeaves(on: root)
        addDCKBees(on: root)
        addDCKDew(on: root)
        addDCKGrass(on: root)
        addDCKButterfly(on: root)
        addDCKStone(on: root)
        addDCKSoil(on: root)
        addDCKCloth(on: root)
        addDCKBase(on: root)
        addDCKShadow(on: root)
        polishSoftRouterPlaneMossCrestMaterials(on: root)
    }

    private static func addDCKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRouterPlaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCKStems(on root: SCNNode) {
        if root.childNode(withName: "htDCKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRouterPlaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRouterPlaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCKBees(on root: SCNNode) {
        if root.childNode(withName: "htDCKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRouterPlaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCKDew(on root: SCNNode) {
        if root.childNode(withName: "htDCKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRouterPlaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRouterPlaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRouterPlaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCKStone(on root: SCNNode) {
        if root.childNode(withName: "htDCKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRouterPlaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRouterPlaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRouterPlaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCKBase(on root: SCNNode) {
        if root.childNode(withName: "htDCKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRouterPlaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRouterPlaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRouterPlaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
