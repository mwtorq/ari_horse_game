import SceneKit
import UIKit

/// Soft HT SoftCalabarBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCalabarBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACSBlooms(on: root)
        addACSStems(on: root)
        addACSLeaves(on: root)
        addACSBees(on: root)
        addACSDew(on: root)
        addACSGrass(on: root)
        addACSButterfly(on: root)
        addACSStone(on: root)
        addACSSoil(on: root)
        addACSCloth(on: root)
        addACSBase(on: root)
        addACSShadow(on: root)
        polishSoftCalabarBeanMossCrestMaterials(on: root)
    }

    private static func addACSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCalabarBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACSStems(on root: SCNNode) {
        if root.childNode(withName: "htACSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCalabarBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCalabarBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACSBees(on root: SCNNode) {
        if root.childNode(withName: "htACSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCalabarBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACSDew(on root: SCNNode) {
        if root.childNode(withName: "htACSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCalabarBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACSGrass(on root: SCNNode) {
        if root.childNode(withName: "htACSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCalabarBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCalabarBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACSStone(on root: SCNNode) {
        if root.childNode(withName: "htACSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCalabarBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACSSoil(on root: SCNNode) {
        if root.childNode(withName: "htACSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCalabarBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACSCloth(on root: SCNNode) {
        if root.childNode(withName: "htACSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCalabarBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACSBase(on root: SCNNode) {
        if root.childNode(withName: "htACSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCalabarBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACSShadow(on root: SCNNode) {
        if root.childNode(withName: "htACSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCalabarBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCalabarBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
