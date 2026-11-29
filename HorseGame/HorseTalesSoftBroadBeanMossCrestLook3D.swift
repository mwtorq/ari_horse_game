import SceneKit
import UIKit

/// Soft HT SoftBroadBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBroadBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACHBlooms(on: root)
        addACHStems(on: root)
        addACHLeaves(on: root)
        addACHBees(on: root)
        addACHDew(on: root)
        addACHGrass(on: root)
        addACHButterfly(on: root)
        addACHStone(on: root)
        addACHSoil(on: root)
        addACHCloth(on: root)
        addACHBase(on: root)
        addACHShadow(on: root)
        polishSoftBroadBeanMossCrestMaterials(on: root)
    }

    private static func addACHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBroadBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACHStems(on root: SCNNode) {
        if root.childNode(withName: "htACHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBroadBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBroadBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACHBees(on root: SCNNode) {
        if root.childNode(withName: "htACHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBroadBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACHDew(on root: SCNNode) {
        if root.childNode(withName: "htACHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBroadBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACHGrass(on root: SCNNode) {
        if root.childNode(withName: "htACHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBroadBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBroadBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACHStone(on root: SCNNode) {
        if root.childNode(withName: "htACHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBroadBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACHSoil(on root: SCNNode) {
        if root.childNode(withName: "htACHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBroadBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACHCloth(on root: SCNNode) {
        if root.childNode(withName: "htACHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBroadBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACHBase(on root: SCNNode) {
        if root.childNode(withName: "htACHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBroadBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACHShadow(on root: SCNNode) {
        if root.childNode(withName: "htACHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBroadBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBroadBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
