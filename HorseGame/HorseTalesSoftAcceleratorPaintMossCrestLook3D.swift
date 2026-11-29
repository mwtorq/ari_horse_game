import SceneKit
import UIKit

/// Soft HT SoftAcceleratorPaintMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAcceleratorPaintMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQIBlooms(on: root)
        addEQIStems(on: root)
        addEQILeaves(on: root)
        addEQIBees(on: root)
        addEQIDew(on: root)
        addEQIGrass(on: root)
        addEQIButterfly(on: root)
        addEQIStone(on: root)
        addEQISoil(on: root)
        addEQICloth(on: root)
        addEQIBase(on: root)
        addEQIShadow(on: root)
        polishSoftAcceleratorPaintMossCrestMaterials(on: root)
    }

    private static func addEQIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAcceleratorPaintMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQIStems(on root: SCNNode) {
        if root.childNode(withName: "htEQIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAcceleratorPaintMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAcceleratorPaintMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQIBees(on root: SCNNode) {
        if root.childNode(withName: "htEQIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAcceleratorPaintMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQIDew(on root: SCNNode) {
        if root.childNode(withName: "htEQIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAcceleratorPaintMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAcceleratorPaintMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAcceleratorPaintMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQIStone(on root: SCNNode) {
        if root.childNode(withName: "htEQIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAcceleratorPaintMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQISoil(on root: SCNNode) {
        if root.childNode(withName: "htEQISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAcceleratorPaintMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQICloth(on root: SCNNode) {
        if root.childNode(withName: "htEQICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAcceleratorPaintMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQIBase(on root: SCNNode) {
        if root.childNode(withName: "htEQIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAcceleratorPaintMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAcceleratorPaintMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAcceleratorPaintMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
