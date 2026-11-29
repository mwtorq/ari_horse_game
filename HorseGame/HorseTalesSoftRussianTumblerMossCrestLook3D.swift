import SceneKit
import UIKit

/// Soft HT SoftRussianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRussianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQWBlooms(on: root)
        addBQWStems(on: root)
        addBQWLeaves(on: root)
        addBQWBees(on: root)
        addBQWDew(on: root)
        addBQWGrass(on: root)
        addBQWButterfly(on: root)
        addBQWStone(on: root)
        addBQWSoil(on: root)
        addBQWCloth(on: root)
        addBQWBase(on: root)
        addBQWShadow(on: root)
        polishSoftRussianTumblerMossCrestMaterials(on: root)
    }

    private static func addBQWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRussianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQWStems(on root: SCNNode) {
        if root.childNode(withName: "htBQWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRussianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRussianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQWBees(on root: SCNNode) {
        if root.childNode(withName: "htBQWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRussianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQWDew(on root: SCNNode) {
        if root.childNode(withName: "htBQWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRussianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRussianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRussianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQWStone(on root: SCNNode) {
        if root.childNode(withName: "htBQWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRussianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRussianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRussianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQWBase(on root: SCNNode) {
        if root.childNode(withName: "htBQWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRussianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRussianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRussianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
