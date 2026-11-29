import SceneKit
import UIKit

/// Soft HT SoftCashewRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCashewRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALNBlooms(on: root)
        addALNStems(on: root)
        addALNLeaves(on: root)
        addALNBees(on: root)
        addALNDew(on: root)
        addALNGrass(on: root)
        addALNButterfly(on: root)
        addALNStone(on: root)
        addALNSoil(on: root)
        addALNCloth(on: root)
        addALNBase(on: root)
        addALNShadow(on: root)
        polishSoftCashewRowMossCrestMaterials(on: root)
    }

    private static func addALNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCashewRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALNStems(on root: SCNNode) {
        if root.childNode(withName: "htALNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCashewRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htALNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCashewRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALNBees(on root: SCNNode) {
        if root.childNode(withName: "htALNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCashewRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALNDew(on root: SCNNode) {
        if root.childNode(withName: "htALNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCashewRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALNGrass(on root: SCNNode) {
        if root.childNode(withName: "htALNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCashewRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCashewRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALNStone(on root: SCNNode) {
        if root.childNode(withName: "htALNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCashewRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALNSoil(on root: SCNNode) {
        if root.childNode(withName: "htALNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCashewRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALNCloth(on root: SCNNode) {
        if root.childNode(withName: "htALNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCashewRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALNBase(on root: SCNNode) {
        if root.childNode(withName: "htALNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCashewRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALNShadow(on root: SCNNode) {
        if root.childNode(withName: "htALNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCashewRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCashewRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
