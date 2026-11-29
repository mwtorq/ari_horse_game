import SceneKit
import UIKit

/// Soft HT SoftAmaranthCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAmaranthCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAmrBlooms(on: root)
        addAmrStems(on: root)
        addAmrLeaves(on: root)
        addAmrBees(on: root)
        addAmrDew(on: root)
        addAmrGrass(on: root)
        addAmrButterfly(on: root)
        addAmrStone(on: root)
        addAmrSoil(on: root)
        addAmrCloth(on: root)
        addAmrBase(on: root)
        addAmrShadow(on: root)
        polishSoftAmaranthCrestMaterials(on: root)
    }

    private static func addAmrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAmrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmrBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAmaranthCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAmrStems(on root: SCNNode) {
        if root.childNode(withName: "htAmrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmrStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAmaranthCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAmrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAmrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmrLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAmaranthCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAmrBees(on root: SCNNode) {
        if root.childNode(withName: "htAmrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmrBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAmaranthCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAmrDew(on root: SCNNode) {
        if root.childNode(withName: "htAmrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmrDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAmaranthCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAmrGrass(on root: SCNNode) {
        if root.childNode(withName: "htAmrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmrGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAmaranthCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAmrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAmrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmrButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAmaranthCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAmrStone(on root: SCNNode) {
        if root.childNode(withName: "htAmrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmrStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAmaranthCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAmrSoil(on root: SCNNode) {
        if root.childNode(withName: "htAmrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmrSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAmaranthCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAmrCloth(on root: SCNNode) {
        if root.childNode(withName: "htAmrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmrCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAmaranthCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAmrBase(on root: SCNNode) {
        if root.childNode(withName: "htAmrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmrBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAmaranthCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAmrShadow(on root: SCNNode) {
        if root.childNode(withName: "htAmrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmrShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAmaranthCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAmaranthCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
