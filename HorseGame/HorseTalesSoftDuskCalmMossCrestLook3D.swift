import SceneKit
import UIKit

/// Soft HT SoftDuskCalmMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDuskCalmMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKasBlooms(on: root)
        addKasStems(on: root)
        addKasLeaves(on: root)
        addKasBees(on: root)
        addKasDew(on: root)
        addKasGrass(on: root)
        addKasButterfly(on: root)
        addKasStone(on: root)
        addKasSoil(on: root)
        addKasCloth(on: root)
        addKasBase(on: root)
        addKasShadow(on: root)
        polishSoftDuskCalmMossCrestMaterials(on: root)
    }

    private static func addKasBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKasBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKasBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDuskCalmMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKasStems(on root: SCNNode) {
        if root.childNode(withName: "htKasStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKasStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDuskCalmMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKasLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKasLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKasLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDuskCalmMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKasBees(on root: SCNNode) {
        if root.childNode(withName: "htKasBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKasBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDuskCalmMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKasDew(on root: SCNNode) {
        if root.childNode(withName: "htKasDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKasDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDuskCalmMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKasGrass(on root: SCNNode) {
        if root.childNode(withName: "htKasGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKasGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDuskCalmMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKasButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKasButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKasButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDuskCalmMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKasStone(on root: SCNNode) {
        if root.childNode(withName: "htKasStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKasStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDuskCalmMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKasSoil(on root: SCNNode) {
        if root.childNode(withName: "htKasSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKasSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDuskCalmMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKasCloth(on root: SCNNode) {
        if root.childNode(withName: "htKasCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKasCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDuskCalmMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKasBase(on root: SCNNode) {
        if root.childNode(withName: "htKasBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKasBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDuskCalmMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKasShadow(on root: SCNNode) {
        if root.childNode(withName: "htKasShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKasShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDuskCalmMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDuskCalmMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
