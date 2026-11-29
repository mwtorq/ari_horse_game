import SceneKit
import UIKit

/// Soft HT SoftToothbrushCupMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftToothbrushCupMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYWBlooms(on: root)
        addDYWStems(on: root)
        addDYWLeaves(on: root)
        addDYWBees(on: root)
        addDYWDew(on: root)
        addDYWGrass(on: root)
        addDYWButterfly(on: root)
        addDYWStone(on: root)
        addDYWSoil(on: root)
        addDYWCloth(on: root)
        addDYWBase(on: root)
        addDYWShadow(on: root)
        polishSoftToothbrushCupMossCrestMaterials(on: root)
    }

    private static func addDYWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softToothbrushCupMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYWStems(on root: SCNNode) {
        if root.childNode(withName: "htDYWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softToothbrushCupMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softToothbrushCupMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYWBees(on root: SCNNode) {
        if root.childNode(withName: "htDYWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softToothbrushCupMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYWDew(on root: SCNNode) {
        if root.childNode(withName: "htDYWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softToothbrushCupMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softToothbrushCupMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softToothbrushCupMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYWStone(on root: SCNNode) {
        if root.childNode(withName: "htDYWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softToothbrushCupMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softToothbrushCupMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softToothbrushCupMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYWBase(on root: SCNNode) {
        if root.childNode(withName: "htDYWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softToothbrushCupMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softToothbrushCupMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftToothbrushCupMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
