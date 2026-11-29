import SceneKit
import UIKit

/// Soft HT SoftRhinoVacMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRhinoVacMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKNBlooms(on: root)
        addCKNStems(on: root)
        addCKNLeaves(on: root)
        addCKNBees(on: root)
        addCKNDew(on: root)
        addCKNGrass(on: root)
        addCKNButterfly(on: root)
        addCKNStone(on: root)
        addCKNSoil(on: root)
        addCKNCloth(on: root)
        addCKNBase(on: root)
        addCKNShadow(on: root)
        polishSoftRhinoVacMossCrestMaterials(on: root)
    }

    private static func addCKNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKNBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRhinoVacMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKNStems(on root: SCNNode) {
        if root.childNode(withName: "htCKNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKNStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRhinoVacMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKNLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRhinoVacMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKNBees(on root: SCNNode) {
        if root.childNode(withName: "htCKNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKNBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRhinoVacMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKNDew(on root: SCNNode) {
        if root.childNode(withName: "htCKNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKNDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRhinoVacMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKNGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRhinoVacMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKNButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRhinoVacMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKNStone(on root: SCNNode) {
        if root.childNode(withName: "htCKNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKNStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRhinoVacMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKNSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRhinoVacMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKNCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRhinoVacMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKNBase(on root: SCNNode) {
        if root.childNode(withName: "htCKNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKNBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRhinoVacMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKNShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRhinoVacMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRhinoVacMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
