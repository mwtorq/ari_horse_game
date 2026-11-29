import SceneKit
import UIKit

/// Soft HT SoftStirrupBendMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupBendMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXKBlooms(on: root)
        addHXKStems(on: root)
        addHXKLeaves(on: root)
        addHXKBees(on: root)
        addHXKDew(on: root)
        addHXKGrass(on: root)
        addHXKButterfly(on: root)
        addHXKStone(on: root)
        addHXKSoil(on: root)
        addHXKCloth(on: root)
        addHXKBase(on: root)
        addHXKShadow(on: root)
        polishSoftStirrupBendMossCrestMaterials(on: root)
    }

    private static func addHXKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupBendMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXKStems(on root: SCNNode) {
        if root.childNode(withName: "htHXKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupBendMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupBendMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXKBees(on root: SCNNode) {
        if root.childNode(withName: "htHXKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupBendMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXKDew(on root: SCNNode) {
        if root.childNode(withName: "htHXKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupBendMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupBendMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupBendMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXKStone(on root: SCNNode) {
        if root.childNode(withName: "htHXKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupBendMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStirrupBendMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStirrupBendMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXKBase(on root: SCNNode) {
        if root.childNode(withName: "htHXKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStirrupBendMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStirrupBendMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupBendMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
