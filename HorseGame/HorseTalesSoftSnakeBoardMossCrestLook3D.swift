import SceneKit
import UIKit

/// Soft HT SoftSnakeBoardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnakeBoardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGKBlooms(on: root)
        addBGKStems(on: root)
        addBGKLeaves(on: root)
        addBGKBees(on: root)
        addBGKDew(on: root)
        addBGKGrass(on: root)
        addBGKButterfly(on: root)
        addBGKStone(on: root)
        addBGKSoil(on: root)
        addBGKCloth(on: root)
        addBGKBase(on: root)
        addBGKShadow(on: root)
        polishSoftSnakeBoardMossCrestMaterials(on: root)
    }

    private static func addBGKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnakeBoardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGKStems(on root: SCNNode) {
        if root.childNode(withName: "htBGKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnakeBoardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnakeBoardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGKBees(on root: SCNNode) {
        if root.childNode(withName: "htBGKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnakeBoardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGKDew(on root: SCNNode) {
        if root.childNode(withName: "htBGKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnakeBoardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnakeBoardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnakeBoardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGKStone(on root: SCNNode) {
        if root.childNode(withName: "htBGKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnakeBoardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSnakeBoardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSnakeBoardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGKBase(on root: SCNNode) {
        if root.childNode(withName: "htBGKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSnakeBoardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSnakeBoardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnakeBoardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
