import SceneKit
import UIKit

/// Soft HT SoftStCroixForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStCroixForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHDBlooms(on: root)
        addCHDStems(on: root)
        addCHDLeaves(on: root)
        addCHDBees(on: root)
        addCHDDew(on: root)
        addCHDGrass(on: root)
        addCHDButterfly(on: root)
        addCHDStone(on: root)
        addCHDSoil(on: root)
        addCHDCloth(on: root)
        addCHDBase(on: root)
        addCHDShadow(on: root)
        polishSoftStCroixForgeMossCrestMaterials(on: root)
    }

    private static func addCHDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHDBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStCroixForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHDStems(on root: SCNNode) {
        if root.childNode(withName: "htCHDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHDStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStCroixForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHDLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStCroixForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHDBees(on root: SCNNode) {
        if root.childNode(withName: "htCHDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHDBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStCroixForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHDDew(on root: SCNNode) {
        if root.childNode(withName: "htCHDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHDDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStCroixForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHDGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStCroixForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHDButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStCroixForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHDStone(on root: SCNNode) {
        if root.childNode(withName: "htCHDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHDStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStCroixForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHDSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStCroixForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHDCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStCroixForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHDBase(on root: SCNNode) {
        if root.childNode(withName: "htCHDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHDBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStCroixForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHDShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStCroixForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStCroixForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
