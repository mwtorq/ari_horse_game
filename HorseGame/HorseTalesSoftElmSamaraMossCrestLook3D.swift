import SceneKit
import UIKit

/// Soft HT SoftElmSamaraMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElmSamaraMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAckBlooms(on: root)
        addAckStems(on: root)
        addAckLeaves(on: root)
        addAckBees(on: root)
        addAckDew(on: root)
        addAckGrass(on: root)
        addAckButterfly(on: root)
        addAckStone(on: root)
        addAckSoil(on: root)
        addAckCloth(on: root)
        addAckBase(on: root)
        addAckShadow(on: root)
        polishSoftElmSamaraMossCrestMaterials(on: root)
    }

    private static func addAckBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAckBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAckBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softElmSamaraMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAckStems(on root: SCNNode) {
        if root.childNode(withName: "htAckStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAckStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softElmSamaraMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAckLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAckLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAckLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softElmSamaraMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAckBees(on root: SCNNode) {
        if root.childNode(withName: "htAckBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAckBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softElmSamaraMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAckDew(on root: SCNNode) {
        if root.childNode(withName: "htAckDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAckDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softElmSamaraMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAckGrass(on root: SCNNode) {
        if root.childNode(withName: "htAckGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAckGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softElmSamaraMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAckButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAckButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAckButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softElmSamaraMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAckStone(on root: SCNNode) {
        if root.childNode(withName: "htAckStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAckStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softElmSamaraMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAckSoil(on root: SCNNode) {
        if root.childNode(withName: "htAckSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAckSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softElmSamaraMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAckCloth(on root: SCNNode) {
        if root.childNode(withName: "htAckCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAckCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softElmSamaraMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAckBase(on root: SCNNode) {
        if root.childNode(withName: "htAckBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAckBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softElmSamaraMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAckShadow(on root: SCNNode) {
        if root.childNode(withName: "htAckShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAckShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softElmSamaraMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElmSamaraMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
