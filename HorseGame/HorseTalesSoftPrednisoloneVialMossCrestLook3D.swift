import SceneKit
import UIKit

/// Soft HT SoftPrednisoloneVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrednisoloneVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHTBlooms(on: root)
        addGHTStems(on: root)
        addGHTLeaves(on: root)
        addGHTBees(on: root)
        addGHTDew(on: root)
        addGHTGrass(on: root)
        addGHTButterfly(on: root)
        addGHTStone(on: root)
        addGHTSoil(on: root)
        addGHTCloth(on: root)
        addGHTBase(on: root)
        addGHTShadow(on: root)
        polishSoftPrednisoloneVialMossCrestMaterials(on: root)
    }

    private static func addGHTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrednisoloneVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHTStems(on root: SCNNode) {
        if root.childNode(withName: "htGHTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrednisoloneVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrednisoloneVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHTBees(on root: SCNNode) {
        if root.childNode(withName: "htGHTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrednisoloneVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHTDew(on root: SCNNode) {
        if root.childNode(withName: "htGHTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrednisoloneVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrednisoloneVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrednisoloneVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHTStone(on root: SCNNode) {
        if root.childNode(withName: "htGHTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrednisoloneVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPrednisoloneVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPrednisoloneVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHTBase(on root: SCNNode) {
        if root.childNode(withName: "htGHTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPrednisoloneVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPrednisoloneVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrednisoloneVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
