import SceneKit
import UIKit

/// Soft HT SoftPennantCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVWBlooms(on: root)
        addIVWStems(on: root)
        addIVWLeaves(on: root)
        addIVWBees(on: root)
        addIVWDew(on: root)
        addIVWGrass(on: root)
        addIVWButterfly(on: root)
        addIVWStone(on: root)
        addIVWSoil(on: root)
        addIVWCloth(on: root)
        addIVWBase(on: root)
        addIVWShadow(on: root)
        polishSoftPennantCaseBarnMossCrestMaterials(on: root)
    }

    private static func addIVWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVWStems(on root: SCNNode) {
        if root.childNode(withName: "htIVWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVWBees(on root: SCNNode) {
        if root.childNode(withName: "htIVWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVWDew(on root: SCNNode) {
        if root.childNode(withName: "htIVWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVWStone(on root: SCNNode) {
        if root.childNode(withName: "htIVWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPennantCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPennantCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVWBase(on root: SCNNode) {
        if root.childNode(withName: "htIVWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPennantCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPennantCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
