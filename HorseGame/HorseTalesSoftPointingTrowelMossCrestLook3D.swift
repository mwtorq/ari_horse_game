import SceneKit
import UIKit

/// Soft HT SoftPointingTrowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPointingTrowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGKBlooms(on: root)
        addDGKStems(on: root)
        addDGKLeaves(on: root)
        addDGKBees(on: root)
        addDGKDew(on: root)
        addDGKGrass(on: root)
        addDGKButterfly(on: root)
        addDGKStone(on: root)
        addDGKSoil(on: root)
        addDGKCloth(on: root)
        addDGKBase(on: root)
        addDGKShadow(on: root)
        polishSoftPointingTrowelMossCrestMaterials(on: root)
    }

    private static func addDGKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPointingTrowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGKStems(on root: SCNNode) {
        if root.childNode(withName: "htDGKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPointingTrowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPointingTrowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGKBees(on root: SCNNode) {
        if root.childNode(withName: "htDGKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPointingTrowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGKDew(on root: SCNNode) {
        if root.childNode(withName: "htDGKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPointingTrowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPointingTrowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPointingTrowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGKStone(on root: SCNNode) {
        if root.childNode(withName: "htDGKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPointingTrowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPointingTrowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPointingTrowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGKBase(on root: SCNNode) {
        if root.childNode(withName: "htDGKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPointingTrowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPointingTrowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPointingTrowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
