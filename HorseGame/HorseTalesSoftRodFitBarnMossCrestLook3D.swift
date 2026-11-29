import SceneKit
import UIKit

/// Soft HT SoftRodFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIWBlooms(on: root)
        addKIWStems(on: root)
        addKIWLeaves(on: root)
        addKIWBees(on: root)
        addKIWDew(on: root)
        addKIWGrass(on: root)
        addKIWButterfly(on: root)
        addKIWStone(on: root)
        addKIWSoil(on: root)
        addKIWCloth(on: root)
        addKIWBase(on: root)
        addKIWShadow(on: root)
        polishSoftRodFitBarnMossCrestMaterials(on: root)
    }

    private static func addKIWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIWStems(on root: SCNNode) {
        if root.childNode(withName: "htKIWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIWBees(on root: SCNNode) {
        if root.childNode(withName: "htKIWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIWDew(on root: SCNNode) {
        if root.childNode(withName: "htKIWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIWGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIWStone(on root: SCNNode) {
        if root.childNode(withName: "htKIWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIWSoil(on root: SCNNode) {
        if root.childNode(withName: "htKIWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRodFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIWCloth(on root: SCNNode) {
        if root.childNode(withName: "htKIWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRodFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIWBase(on root: SCNNode) {
        if root.childNode(withName: "htKIWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRodFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIWShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRodFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
