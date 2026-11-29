import SceneKit
import UIKit

/// Soft HT SoftBlanketWashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketWashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQWBlooms(on: root)
        addHQWStems(on: root)
        addHQWLeaves(on: root)
        addHQWBees(on: root)
        addHQWDew(on: root)
        addHQWGrass(on: root)
        addHQWButterfly(on: root)
        addHQWStone(on: root)
        addHQWSoil(on: root)
        addHQWCloth(on: root)
        addHQWBase(on: root)
        addHQWShadow(on: root)
        polishSoftBlanketWashMossCrestMaterials(on: root)
    }

    private static func addHQWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketWashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQWStems(on root: SCNNode) {
        if root.childNode(withName: "htHQWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketWashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketWashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQWBees(on root: SCNNode) {
        if root.childNode(withName: "htHQWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketWashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQWDew(on root: SCNNode) {
        if root.childNode(withName: "htHQWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketWashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketWashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketWashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQWStone(on root: SCNNode) {
        if root.childNode(withName: "htHQWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketWashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlanketWashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlanketWashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQWBase(on root: SCNNode) {
        if root.childNode(withName: "htHQWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlanketWashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBlanketWashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketWashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
