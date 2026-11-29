import SceneKit
import UIKit

/// Soft HT BlazingStar accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBlazingStarLook3D {

    static func applyAll(on root: SCNNode) {
        addBzsBlooms(on: root)
        addBzsStems(on: root)
        addBzsLeaves(on: root)
        addBzsBees(on: root)
        addBzsDew(on: root)
        addBzsGrass(on: root)
        addBzsButterfly(on: root)
        addBzsStone(on: root)
        addBzsSoil(on: root)
        addBzsCloth(on: root)
        addBzsBase(on: root)
        addBzsShadow(on: root)
        polishBlazingStarMaterials(on: root)
    }

    private static func addBzsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBzsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.blazingStarBloom(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.24, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBzsStems(on root: SCNNode) {
        if root.childNode(withName: "htBzsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.blazingStarStem(index: i)
            st.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.12, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBzsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBzsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.blazingStarLeaf(index: i)
            l.position = SCNVector3(p.x + 0.55 + Float(i) * 0.12, 0.27, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBzsBees(on root: SCNNode) {
        if root.childNode(withName: "htBzsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.blazingStarBee(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i) * 0.12, 0.34, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBzsDew(on root: SCNNode) {
        if root.childNode(withName: "htBzsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.blazingStarDew(index: i)
            d.position = SCNVector3(p.x + 0.65 + Float(i) * 0.08, 0.13, p.z + -0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBzsGrass(on root: SCNNode) {
        if root.childNode(withName: "htBzsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.blazingStarGrass(index: i)
            g.position = SCNVector3(p.x + 0.5 + Float(i) * 0.1, 0.26, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBzsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBzsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.blazingStarButterfly(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.2, 0.4, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBzsStone(on root: SCNNode) {
        if root.childNode(withName: "htBzsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.blazingStarStone(index: i)
            st.position = SCNVector3(p.x + 0.45 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBzsSoil(on root: SCNNode) {
        if root.childNode(withName: "htBzsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.blazingStarSoil()
        so.position = SCNVector3(p.x + 0.75, 0.03, p.z + -0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addBzsCloth(on root: SCNNode) {
        if root.childNode(withName: "htBzsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.blazingStarCloth()
        c.position = SCNVector3(p.x + 0.75, 0.04, p.z + -0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBzsBase(on root: SCNNode) {
        if root.childNode(withName: "htBzsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.blazingStarBase()
        b.position = SCNVector3(p.x + 0.75, 0.01, p.z + -0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBzsShadow(on root: SCNNode) {
        if root.childNode(withName: "htBzsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.blazingStarShadow()
        sh.position = SCNVector3(p.x + 0.75, 0.005, p.z + -0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBlazingStarMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
