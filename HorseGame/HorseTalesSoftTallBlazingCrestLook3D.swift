import SceneKit
import UIKit

/// Soft HT SoftTallBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTallBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTbcBlooms(on: root)
        addTbcStems(on: root)
        addTbcLeaves(on: root)
        addTbcBees(on: root)
        addTbcDew(on: root)
        addTbcGrass(on: root)
        addTbcButterfly(on: root)
        addTbcStone(on: root)
        addTbcSoil(on: root)
        addTbcCloth(on: root)
        addTbcBase(on: root)
        addTbcShadow(on: root)
        polishSoftTallBlazingCrestMaterials(on: root)
    }

    private static func addTbcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTbcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbcBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTallBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTbcStems(on root: SCNNode) {
        if root.childNode(withName: "htTbcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbcStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTallBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTbcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTbcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbcLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTallBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTbcBees(on root: SCNNode) {
        if root.childNode(withName: "htTbcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbcBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTallBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTbcDew(on root: SCNNode) {
        if root.childNode(withName: "htTbcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbcDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTallBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTbcGrass(on root: SCNNode) {
        if root.childNode(withName: "htTbcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbcGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTallBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTbcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTbcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbcButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTallBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTbcStone(on root: SCNNode) {
        if root.childNode(withName: "htTbcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbcStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTallBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTbcSoil(on root: SCNNode) {
        if root.childNode(withName: "htTbcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbcSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTallBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTbcCloth(on root: SCNNode) {
        if root.childNode(withName: "htTbcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbcCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTallBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTbcBase(on root: SCNNode) {
        if root.childNode(withName: "htTbcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbcBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTallBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTbcShadow(on root: SCNNode) {
        if root.childNode(withName: "htTbcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTbcShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTallBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTallBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
