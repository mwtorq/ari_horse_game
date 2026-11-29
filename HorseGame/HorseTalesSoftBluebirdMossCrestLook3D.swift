import SceneKit
import UIKit

/// Soft HT SoftBluebirdMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBluebirdMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDtaBlooms(on: root)
        addDtaStems(on: root)
        addDtaLeaves(on: root)
        addDtaBees(on: root)
        addDtaDew(on: root)
        addDtaGrass(on: root)
        addDtaButterfly(on: root)
        addDtaStone(on: root)
        addDtaSoil(on: root)
        addDtaCloth(on: root)
        addDtaBase(on: root)
        addDtaShadow(on: root)
        polishSoftBluebirdMossCrestMaterials(on: root)
    }

    private static func addDtaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDtaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtaBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBluebirdMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDtaStems(on root: SCNNode) {
        if root.childNode(withName: "htDtaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtaStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBluebirdMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDtaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDtaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtaLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBluebirdMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDtaBees(on root: SCNNode) {
        if root.childNode(withName: "htDtaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtaBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBluebirdMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDtaDew(on root: SCNNode) {
        if root.childNode(withName: "htDtaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtaDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBluebirdMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDtaGrass(on root: SCNNode) {
        if root.childNode(withName: "htDtaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtaGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBluebirdMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDtaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDtaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtaButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBluebirdMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDtaStone(on root: SCNNode) {
        if root.childNode(withName: "htDtaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtaStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBluebirdMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDtaSoil(on root: SCNNode) {
        if root.childNode(withName: "htDtaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtaSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBluebirdMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDtaCloth(on root: SCNNode) {
        if root.childNode(withName: "htDtaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtaCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBluebirdMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDtaBase(on root: SCNNode) {
        if root.childNode(withName: "htDtaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtaBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBluebirdMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDtaShadow(on root: SCNNode) {
        if root.childNode(withName: "htDtaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtaShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBluebirdMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBluebirdMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
