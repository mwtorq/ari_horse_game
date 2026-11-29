import SceneKit
import UIKit

/// Soft HT SoftBackCinchBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBackCinchBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJKBlooms(on: root)
        addFJKStems(on: root)
        addFJKLeaves(on: root)
        addFJKBees(on: root)
        addFJKDew(on: root)
        addFJKGrass(on: root)
        addFJKButterfly(on: root)
        addFJKStone(on: root)
        addFJKSoil(on: root)
        addFJKCloth(on: root)
        addFJKBase(on: root)
        addFJKShadow(on: root)
        polishSoftBackCinchBarnMossCrestMaterials(on: root)
    }

    private static func addFJKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBackCinchBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJKStems(on root: SCNNode) {
        if root.childNode(withName: "htFJKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBackCinchBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBackCinchBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJKBees(on root: SCNNode) {
        if root.childNode(withName: "htFJKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBackCinchBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJKDew(on root: SCNNode) {
        if root.childNode(withName: "htFJKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBackCinchBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBackCinchBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBackCinchBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJKStone(on root: SCNNode) {
        if root.childNode(withName: "htFJKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBackCinchBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBackCinchBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBackCinchBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJKBase(on root: SCNNode) {
        if root.childNode(withName: "htFJKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBackCinchBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBackCinchBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBackCinchBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
