import SceneKit
import UIKit

/// Soft HT SoftLablabBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLablabBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACNBlooms(on: root)
        addACNStems(on: root)
        addACNLeaves(on: root)
        addACNBees(on: root)
        addACNDew(on: root)
        addACNGrass(on: root)
        addACNButterfly(on: root)
        addACNStone(on: root)
        addACNSoil(on: root)
        addACNCloth(on: root)
        addACNBase(on: root)
        addACNShadow(on: root)
        polishSoftLablabBeanMossCrestMaterials(on: root)
    }

    private static func addACNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACNBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLablabBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACNStems(on root: SCNNode) {
        if root.childNode(withName: "htACNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACNStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLablabBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACNLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLablabBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACNBees(on root: SCNNode) {
        if root.childNode(withName: "htACNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACNBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLablabBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACNDew(on root: SCNNode) {
        if root.childNode(withName: "htACNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACNDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLablabBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACNGrass(on root: SCNNode) {
        if root.childNode(withName: "htACNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACNGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLablabBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACNButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLablabBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACNStone(on root: SCNNode) {
        if root.childNode(withName: "htACNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACNStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLablabBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACNSoil(on root: SCNNode) {
        if root.childNode(withName: "htACNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACNSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLablabBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACNCloth(on root: SCNNode) {
        if root.childNode(withName: "htACNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACNCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLablabBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACNBase(on root: SCNNode) {
        if root.childNode(withName: "htACNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACNBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLablabBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACNShadow(on root: SCNNode) {
        if root.childNode(withName: "htACNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACNShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLablabBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLablabBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
