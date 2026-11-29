import SceneKit
import UIKit

/// Soft HT SoftAccipiterNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAccipiterNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKABlooms(on: root)
        addBKAStems(on: root)
        addBKALeaves(on: root)
        addBKABees(on: root)
        addBKADew(on: root)
        addBKAGrass(on: root)
        addBKAButterfly(on: root)
        addBKAStone(on: root)
        addBKASoil(on: root)
        addBKACloth(on: root)
        addBKABase(on: root)
        addBKAShadow(on: root)
        polishSoftAccipiterNestMossCrestMaterials(on: root)
    }

    private static func addBKABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAccipiterNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKAStems(on root: SCNNode) {
        if root.childNode(withName: "htBKAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAccipiterNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAccipiterNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKABees(on root: SCNNode) {
        if root.childNode(withName: "htBKABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAccipiterNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKADew(on root: SCNNode) {
        if root.childNode(withName: "htBKADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAccipiterNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAccipiterNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAccipiterNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKAStone(on root: SCNNode) {
        if root.childNode(withName: "htBKAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAccipiterNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKASoil(on root: SCNNode) {
        if root.childNode(withName: "htBKASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAccipiterNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKACloth(on root: SCNNode) {
        if root.childNode(withName: "htBKACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAccipiterNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKABase(on root: SCNNode) {
        if root.childNode(withName: "htBKABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAccipiterNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAccipiterNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAccipiterNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
