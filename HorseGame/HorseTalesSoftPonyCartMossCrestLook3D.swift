import SceneKit
import UIKit

/// Soft HT SoftPonyCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPonyCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZNBlooms(on: root)
        addBZNStems(on: root)
        addBZNLeaves(on: root)
        addBZNBees(on: root)
        addBZNDew(on: root)
        addBZNGrass(on: root)
        addBZNButterfly(on: root)
        addBZNStone(on: root)
        addBZNSoil(on: root)
        addBZNCloth(on: root)
        addBZNBase(on: root)
        addBZNShadow(on: root)
        polishSoftPonyCartMossCrestMaterials(on: root)
    }

    private static func addBZNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPonyCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZNStems(on root: SCNNode) {
        if root.childNode(withName: "htBZNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPonyCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPonyCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZNBees(on root: SCNNode) {
        if root.childNode(withName: "htBZNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPonyCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZNDew(on root: SCNNode) {
        if root.childNode(withName: "htBZNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPonyCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPonyCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPonyCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZNStone(on root: SCNNode) {
        if root.childNode(withName: "htBZNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPonyCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPonyCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPonyCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZNBase(on root: SCNNode) {
        if root.childNode(withName: "htBZNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPonyCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPonyCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPonyCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
