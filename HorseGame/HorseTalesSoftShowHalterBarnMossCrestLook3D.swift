import SceneKit
import UIKit

/// Soft HT SoftShowHalterBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShowHalterBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZKBlooms(on: root)
        addFZKStems(on: root)
        addFZKLeaves(on: root)
        addFZKBees(on: root)
        addFZKDew(on: root)
        addFZKGrass(on: root)
        addFZKButterfly(on: root)
        addFZKStone(on: root)
        addFZKSoil(on: root)
        addFZKCloth(on: root)
        addFZKBase(on: root)
        addFZKShadow(on: root)
        polishSoftShowHalterBarnMossCrestMaterials(on: root)
    }

    private static func addFZKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softShowHalterBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZKStems(on root: SCNNode) {
        if root.childNode(withName: "htFZKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softShowHalterBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softShowHalterBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZKBees(on root: SCNNode) {
        if root.childNode(withName: "htFZKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softShowHalterBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZKDew(on root: SCNNode) {
        if root.childNode(withName: "htFZKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softShowHalterBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softShowHalterBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softShowHalterBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZKStone(on root: SCNNode) {
        if root.childNode(withName: "htFZKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softShowHalterBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShowHalterBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShowHalterBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZKBase(on root: SCNNode) {
        if root.childNode(withName: "htFZKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShowHalterBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShowHalterBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShowHalterBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
