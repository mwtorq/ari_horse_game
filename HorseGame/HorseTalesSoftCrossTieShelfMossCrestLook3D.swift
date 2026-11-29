import SceneKit
import UIKit

/// Soft HT SoftCrossTieShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDEBlooms(on: root)
        addHDEStems(on: root)
        addHDELeaves(on: root)
        addHDEBees(on: root)
        addHDEDew(on: root)
        addHDEGrass(on: root)
        addHDEButterfly(on: root)
        addHDEStone(on: root)
        addHDESoil(on: root)
        addHDECloth(on: root)
        addHDEBase(on: root)
        addHDEShadow(on: root)
        polishSoftCrossTieShelfMossCrestMaterials(on: root)
    }

    private static func addHDEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDEStems(on root: SCNNode) {
        if root.childNode(withName: "htHDEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDEBees(on root: SCNNode) {
        if root.childNode(withName: "htHDEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDEDew(on root: SCNNode) {
        if root.childNode(withName: "htHDEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDEStone(on root: SCNNode) {
        if root.childNode(withName: "htHDEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDESoil(on root: SCNNode) {
        if root.childNode(withName: "htHDESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrossTieShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDECloth(on root: SCNNode) {
        if root.childNode(withName: "htHDECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrossTieShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDEBase(on root: SCNNode) {
        if root.childNode(withName: "htHDEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrossTieShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrossTieShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
