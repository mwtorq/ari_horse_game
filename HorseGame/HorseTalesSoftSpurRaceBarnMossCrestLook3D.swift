import SceneKit
import UIKit

/// Soft HT SoftSpurRaceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurRaceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNEBlooms(on: root)
        addGNEStems(on: root)
        addGNELeaves(on: root)
        addGNEBees(on: root)
        addGNEDew(on: root)
        addGNEGrass(on: root)
        addGNEButterfly(on: root)
        addGNEStone(on: root)
        addGNESoil(on: root)
        addGNECloth(on: root)
        addGNEBase(on: root)
        addGNEShadow(on: root)
        polishSoftSpurRaceBarnMossCrestMaterials(on: root)
    }

    private static func addGNEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurRaceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNEStems(on root: SCNNode) {
        if root.childNode(withName: "htGNEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurRaceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNELeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurRaceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNEBees(on root: SCNNode) {
        if root.childNode(withName: "htGNEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurRaceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNEDew(on root: SCNNode) {
        if root.childNode(withName: "htGNEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurRaceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNEGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurRaceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurRaceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNEStone(on root: SCNNode) {
        if root.childNode(withName: "htGNEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurRaceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNESoil(on root: SCNNode) {
        if root.childNode(withName: "htGNESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpurRaceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNECloth(on root: SCNNode) {
        if root.childNode(withName: "htGNECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpurRaceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNEBase(on root: SCNNode) {
        if root.childNode(withName: "htGNEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpurRaceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNEShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpurRaceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurRaceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
