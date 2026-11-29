import SceneKit
import UIKit

/// Soft HT SoftDryingBayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDryingBayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBANBlooms(on: root)
        addBANStems(on: root)
        addBANLeaves(on: root)
        addBANBees(on: root)
        addBANDew(on: root)
        addBANGrass(on: root)
        addBANButterfly(on: root)
        addBANStone(on: root)
        addBANSoil(on: root)
        addBANCloth(on: root)
        addBANBase(on: root)
        addBANShadow(on: root)
        polishSoftDryingBayMossCrestMaterials(on: root)
    }

    private static func addBANBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBANBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBANBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDryingBayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBANStems(on root: SCNNode) {
        if root.childNode(withName: "htBANStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBANStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDryingBayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBANLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBANLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBANLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDryingBayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBANBees(on root: SCNNode) {
        if root.childNode(withName: "htBANBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBANBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDryingBayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBANDew(on root: SCNNode) {
        if root.childNode(withName: "htBANDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBANDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDryingBayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBANGrass(on root: SCNNode) {
        if root.childNode(withName: "htBANGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBANGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDryingBayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBANButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBANButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBANButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDryingBayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBANStone(on root: SCNNode) {
        if root.childNode(withName: "htBANStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBANStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDryingBayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBANSoil(on root: SCNNode) {
        if root.childNode(withName: "htBANSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBANSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDryingBayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBANCloth(on root: SCNNode) {
        if root.childNode(withName: "htBANCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBANCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDryingBayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBANBase(on root: SCNNode) {
        if root.childNode(withName: "htBANBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBANBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDryingBayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBANShadow(on root: SCNNode) {
        if root.childNode(withName: "htBANShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBANShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDryingBayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDryingBayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
