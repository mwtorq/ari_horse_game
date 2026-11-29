import SceneKit
import UIKit

/// Soft HT SoftCopybookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCopybookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZskBlooms(on: root)
        addZskStems(on: root)
        addZskLeaves(on: root)
        addZskBees(on: root)
        addZskDew(on: root)
        addZskGrass(on: root)
        addZskButterfly(on: root)
        addZskStone(on: root)
        addZskSoil(on: root)
        addZskCloth(on: root)
        addZskBase(on: root)
        addZskShadow(on: root)
        polishSoftCopybookMossCrestMaterials(on: root)
    }

    private static func addZskBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZskBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZskBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCopybookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZskStems(on root: SCNNode) {
        if root.childNode(withName: "htZskStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZskStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCopybookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZskLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZskLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZskLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCopybookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZskBees(on root: SCNNode) {
        if root.childNode(withName: "htZskBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZskBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCopybookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZskDew(on root: SCNNode) {
        if root.childNode(withName: "htZskDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZskDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCopybookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZskGrass(on root: SCNNode) {
        if root.childNode(withName: "htZskGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZskGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCopybookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZskButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZskButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZskButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCopybookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZskStone(on root: SCNNode) {
        if root.childNode(withName: "htZskStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZskStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCopybookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZskSoil(on root: SCNNode) {
        if root.childNode(withName: "htZskSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZskSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCopybookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZskCloth(on root: SCNNode) {
        if root.childNode(withName: "htZskCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZskCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCopybookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZskBase(on root: SCNNode) {
        if root.childNode(withName: "htZskBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZskBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCopybookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZskShadow(on root: SCNNode) {
        if root.childNode(withName: "htZskShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZskShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCopybookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCopybookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
