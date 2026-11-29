import SceneKit
import UIKit

/// Soft HT SoftCilantroRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCilantroRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHNBlooms(on: root)
        addAHNStems(on: root)
        addAHNLeaves(on: root)
        addAHNBees(on: root)
        addAHNDew(on: root)
        addAHNGrass(on: root)
        addAHNButterfly(on: root)
        addAHNStone(on: root)
        addAHNSoil(on: root)
        addAHNCloth(on: root)
        addAHNBase(on: root)
        addAHNShadow(on: root)
        polishSoftCilantroRowMossCrestMaterials(on: root)
    }

    private static func addAHNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCilantroRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHNStems(on root: SCNNode) {
        if root.childNode(withName: "htAHNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCilantroRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCilantroRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHNBees(on root: SCNNode) {
        if root.childNode(withName: "htAHNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCilantroRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHNDew(on root: SCNNode) {
        if root.childNode(withName: "htAHNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCilantroRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHNGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCilantroRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCilantroRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHNStone(on root: SCNNode) {
        if root.childNode(withName: "htAHNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCilantroRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHNSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCilantroRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHNCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCilantroRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHNBase(on root: SCNNode) {
        if root.childNode(withName: "htAHNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCilantroRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHNShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCilantroRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCilantroRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
