import SceneKit
import UIKit

/// Soft HT SoftNuthatchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNuthatchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGtaBlooms(on: root)
        addGtaStems(on: root)
        addGtaLeaves(on: root)
        addGtaBees(on: root)
        addGtaDew(on: root)
        addGtaGrass(on: root)
        addGtaButterfly(on: root)
        addGtaStone(on: root)
        addGtaSoil(on: root)
        addGtaCloth(on: root)
        addGtaBase(on: root)
        addGtaShadow(on: root)
        polishSoftNuthatchMossCrestMaterials(on: root)
    }

    private static func addGtaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGtaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtaBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNuthatchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGtaStems(on root: SCNNode) {
        if root.childNode(withName: "htGtaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtaStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNuthatchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGtaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGtaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtaLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNuthatchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGtaBees(on root: SCNNode) {
        if root.childNode(withName: "htGtaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtaBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNuthatchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGtaDew(on root: SCNNode) {
        if root.childNode(withName: "htGtaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtaDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNuthatchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGtaGrass(on root: SCNNode) {
        if root.childNode(withName: "htGtaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtaGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNuthatchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGtaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGtaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtaButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNuthatchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGtaStone(on root: SCNNode) {
        if root.childNode(withName: "htGtaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtaStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNuthatchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGtaSoil(on root: SCNNode) {
        if root.childNode(withName: "htGtaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtaSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNuthatchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGtaCloth(on root: SCNNode) {
        if root.childNode(withName: "htGtaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtaCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNuthatchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGtaBase(on root: SCNNode) {
        if root.childNode(withName: "htGtaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtaBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNuthatchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGtaShadow(on root: SCNNode) {
        if root.childNode(withName: "htGtaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtaShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNuthatchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNuthatchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
