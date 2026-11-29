import SceneKit
import UIKit

/// Soft HT SoftMartingaleOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXWBlooms(on: root)
        addHXWStems(on: root)
        addHXWLeaves(on: root)
        addHXWBees(on: root)
        addHXWDew(on: root)
        addHXWGrass(on: root)
        addHXWButterfly(on: root)
        addHXWStone(on: root)
        addHXWSoil(on: root)
        addHXWCloth(on: root)
        addHXWBase(on: root)
        addHXWShadow(on: root)
        polishSoftMartingaleOilMossCrestMaterials(on: root)
    }

    private static func addHXWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXWStems(on root: SCNNode) {
        if root.childNode(withName: "htHXWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXWBees(on root: SCNNode) {
        if root.childNode(withName: "htHXWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXWDew(on root: SCNNode) {
        if root.childNode(withName: "htHXWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXWStone(on root: SCNNode) {
        if root.childNode(withName: "htHXWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMartingaleOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMartingaleOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXWBase(on root: SCNNode) {
        if root.childNode(withName: "htHXWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMartingaleOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMartingaleOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
