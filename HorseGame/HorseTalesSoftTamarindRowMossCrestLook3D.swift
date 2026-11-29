import SceneKit
import UIKit

/// Soft HT SoftTamarindRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTamarindRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANDBlooms(on: root)
        addANDStems(on: root)
        addANDLeaves(on: root)
        addANDBees(on: root)
        addANDDew(on: root)
        addANDGrass(on: root)
        addANDButterfly(on: root)
        addANDStone(on: root)
        addANDSoil(on: root)
        addANDCloth(on: root)
        addANDBase(on: root)
        addANDShadow(on: root)
        polishSoftTamarindRowMossCrestMaterials(on: root)
    }

    private static func addANDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANDBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTamarindRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANDStems(on root: SCNNode) {
        if root.childNode(withName: "htANDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANDStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTamarindRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htANDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANDLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTamarindRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANDBees(on root: SCNNode) {
        if root.childNode(withName: "htANDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANDBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTamarindRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANDDew(on root: SCNNode) {
        if root.childNode(withName: "htANDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANDDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTamarindRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANDGrass(on root: SCNNode) {
        if root.childNode(withName: "htANDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANDGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTamarindRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANDButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTamarindRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANDStone(on root: SCNNode) {
        if root.childNode(withName: "htANDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANDStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTamarindRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANDSoil(on root: SCNNode) {
        if root.childNode(withName: "htANDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANDSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTamarindRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANDCloth(on root: SCNNode) {
        if root.childNode(withName: "htANDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANDCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTamarindRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANDBase(on root: SCNNode) {
        if root.childNode(withName: "htANDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANDBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTamarindRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANDShadow(on root: SCNNode) {
        if root.childNode(withName: "htANDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANDShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTamarindRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTamarindRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
