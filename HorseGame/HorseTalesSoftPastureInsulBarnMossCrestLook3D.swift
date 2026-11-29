import SceneKit
import UIKit

/// Soft HT SoftPastureInsulBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureInsulBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZKBlooms(on: root)
        addGZKStems(on: root)
        addGZKLeaves(on: root)
        addGZKBees(on: root)
        addGZKDew(on: root)
        addGZKGrass(on: root)
        addGZKButterfly(on: root)
        addGZKStone(on: root)
        addGZKSoil(on: root)
        addGZKCloth(on: root)
        addGZKBase(on: root)
        addGZKShadow(on: root)
        polishSoftPastureInsulBarnMossCrestMaterials(on: root)
    }

    private static func addGZKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureInsulBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZKStems(on root: SCNNode) {
        if root.childNode(withName: "htGZKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureInsulBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureInsulBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZKBees(on root: SCNNode) {
        if root.childNode(withName: "htGZKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureInsulBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZKDew(on root: SCNNode) {
        if root.childNode(withName: "htGZKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureInsulBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureInsulBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureInsulBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZKStone(on root: SCNNode) {
        if root.childNode(withName: "htGZKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureInsulBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPastureInsulBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPastureInsulBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZKBase(on root: SCNNode) {
        if root.childNode(withName: "htGZKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPastureInsulBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPastureInsulBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureInsulBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
