import SceneKit
import UIKit

/// Soft HT SoftInstrumentPanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInstrumentPanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFUBlooms(on: root)
        addGFUStems(on: root)
        addGFULeaves(on: root)
        addGFUBees(on: root)
        addGFUDew(on: root)
        addGFUGrass(on: root)
        addGFUButterfly(on: root)
        addGFUStone(on: root)
        addGFUSoil(on: root)
        addGFUCloth(on: root)
        addGFUBase(on: root)
        addGFUShadow(on: root)
        polishSoftInstrumentPanMossCrestMaterials(on: root)
    }

    private static func addGFUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softInstrumentPanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFUStems(on root: SCNNode) {
        if root.childNode(withName: "htGFUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softInstrumentPanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softInstrumentPanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFUBees(on root: SCNNode) {
        if root.childNode(withName: "htGFUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softInstrumentPanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFUDew(on root: SCNNode) {
        if root.childNode(withName: "htGFUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softInstrumentPanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softInstrumentPanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softInstrumentPanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFUStone(on root: SCNNode) {
        if root.childNode(withName: "htGFUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softInstrumentPanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInstrumentPanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInstrumentPanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFUBase(on root: SCNNode) {
        if root.childNode(withName: "htGFUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInstrumentPanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softInstrumentPanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInstrumentPanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
