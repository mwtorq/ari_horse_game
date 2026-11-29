import SceneKit
import UIKit

/// Soft HT SoftWhelkShellMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhelkShellMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBejBlooms(on: root)
        addBejStems(on: root)
        addBejLeaves(on: root)
        addBejBees(on: root)
        addBejDew(on: root)
        addBejGrass(on: root)
        addBejButterfly(on: root)
        addBejStone(on: root)
        addBejSoil(on: root)
        addBejCloth(on: root)
        addBejBase(on: root)
        addBejShadow(on: root)
        polishSoftWhelkShellMossCrestMaterials(on: root)
    }

    private static func addBejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBejBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhelkShellMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBejStems(on root: SCNNode) {
        if root.childNode(withName: "htBejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBejStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhelkShellMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBejLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhelkShellMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBejBees(on root: SCNNode) {
        if root.childNode(withName: "htBejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBejBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhelkShellMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBejDew(on root: SCNNode) {
        if root.childNode(withName: "htBejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBejDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhelkShellMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBejGrass(on root: SCNNode) {
        if root.childNode(withName: "htBejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBejGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhelkShellMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBejButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhelkShellMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBejStone(on root: SCNNode) {
        if root.childNode(withName: "htBejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBejStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhelkShellMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBejSoil(on root: SCNNode) {
        if root.childNode(withName: "htBejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBejSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWhelkShellMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBejCloth(on root: SCNNode) {
        if root.childNode(withName: "htBejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBejCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWhelkShellMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBejBase(on root: SCNNode) {
        if root.childNode(withName: "htBejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBejBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWhelkShellMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBejShadow(on root: SCNNode) {
        if root.childNode(withName: "htBejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBejShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWhelkShellMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhelkShellMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
