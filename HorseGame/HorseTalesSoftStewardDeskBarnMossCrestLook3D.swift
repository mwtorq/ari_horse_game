import SceneKit
import UIKit

/// Soft HT SoftStewardDeskBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStewardDeskBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJKBlooms(on: root)
        addGJKStems(on: root)
        addGJKLeaves(on: root)
        addGJKBees(on: root)
        addGJKDew(on: root)
        addGJKGrass(on: root)
        addGJKButterfly(on: root)
        addGJKStone(on: root)
        addGJKSoil(on: root)
        addGJKCloth(on: root)
        addGJKBase(on: root)
        addGJKShadow(on: root)
        polishSoftStewardDeskBarnMossCrestMaterials(on: root)
    }

    private static func addGJKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStewardDeskBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJKStems(on root: SCNNode) {
        if root.childNode(withName: "htGJKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStewardDeskBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStewardDeskBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJKBees(on root: SCNNode) {
        if root.childNode(withName: "htGJKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStewardDeskBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJKDew(on root: SCNNode) {
        if root.childNode(withName: "htGJKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStewardDeskBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJKGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStewardDeskBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStewardDeskBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJKStone(on root: SCNNode) {
        if root.childNode(withName: "htGJKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStewardDeskBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJKSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStewardDeskBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJKCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStewardDeskBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJKBase(on root: SCNNode) {
        if root.childNode(withName: "htGJKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStewardDeskBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJKShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStewardDeskBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStewardDeskBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
