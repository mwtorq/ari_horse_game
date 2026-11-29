import SceneKit
import UIKit

/// Soft HT SoftCropMossFieldCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropMossFieldCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGbiBlooms(on: root)
        addGbiStems(on: root)
        addGbiLeaves(on: root)
        addGbiBees(on: root)
        addGbiDew(on: root)
        addGbiGrass(on: root)
        addGbiButterfly(on: root)
        addGbiStone(on: root)
        addGbiSoil(on: root)
        addGbiCloth(on: root)
        addGbiBase(on: root)
        addGbiShadow(on: root)
        polishSoftCropMossFieldCrestMaterials(on: root)
    }

    private static func addGbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropMossFieldCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbiStems(on root: SCNNode) {
        if root.childNode(withName: "htGbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropMossFieldCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropMossFieldCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGbiBees(on root: SCNNode) {
        if root.childNode(withName: "htGbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropMossFieldCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbiDew(on root: SCNNode) {
        if root.childNode(withName: "htGbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropMossFieldCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htGbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropMossFieldCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropMossFieldCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbiStone(on root: SCNNode) {
        if root.childNode(withName: "htGbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropMossFieldCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htGbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropMossFieldCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htGbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropMossFieldCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbiBase(on root: SCNNode) {
        if root.childNode(withName: "htGbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropMossFieldCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htGbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCropMossFieldCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropMossFieldCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
