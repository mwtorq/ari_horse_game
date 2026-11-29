import SceneKit
import UIKit

/// Soft HT SoftCedarBerryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCedarBerryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIckBlooms(on: root)
        addIckStems(on: root)
        addIckLeaves(on: root)
        addIckBees(on: root)
        addIckDew(on: root)
        addIckGrass(on: root)
        addIckButterfly(on: root)
        addIckStone(on: root)
        addIckSoil(on: root)
        addIckCloth(on: root)
        addIckBase(on: root)
        addIckShadow(on: root)
        polishSoftCedarBerryMossCrestMaterials(on: root)
    }

    private static func addIckBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIckBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIckBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCedarBerryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIckStems(on root: SCNNode) {
        if root.childNode(withName: "htIckStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIckStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCedarBerryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIckLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIckLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIckLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCedarBerryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIckBees(on root: SCNNode) {
        if root.childNode(withName: "htIckBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIckBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCedarBerryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIckDew(on root: SCNNode) {
        if root.childNode(withName: "htIckDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIckDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCedarBerryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIckGrass(on root: SCNNode) {
        if root.childNode(withName: "htIckGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIckGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCedarBerryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIckButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIckButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIckButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCedarBerryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIckStone(on root: SCNNode) {
        if root.childNode(withName: "htIckStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIckStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCedarBerryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIckSoil(on root: SCNNode) {
        if root.childNode(withName: "htIckSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIckSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCedarBerryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIckCloth(on root: SCNNode) {
        if root.childNode(withName: "htIckCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIckCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCedarBerryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIckBase(on root: SCNNode) {
        if root.childNode(withName: "htIckBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIckBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCedarBerryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIckShadow(on root: SCNNode) {
        if root.childNode(withName: "htIckShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIckShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCedarBerryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCedarBerryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
