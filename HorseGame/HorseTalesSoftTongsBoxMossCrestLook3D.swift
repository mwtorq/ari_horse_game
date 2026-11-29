import SceneKit
import UIKit

/// Soft HT SoftTongsBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTongsBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYJBlooms(on: root)
        addEYJStems(on: root)
        addEYJLeaves(on: root)
        addEYJBees(on: root)
        addEYJDew(on: root)
        addEYJGrass(on: root)
        addEYJButterfly(on: root)
        addEYJStone(on: root)
        addEYJSoil(on: root)
        addEYJCloth(on: root)
        addEYJBase(on: root)
        addEYJShadow(on: root)
        polishSoftTongsBoxMossCrestMaterials(on: root)
    }

    private static func addEYJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTongsBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYJStems(on root: SCNNode) {
        if root.childNode(withName: "htEYJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTongsBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTongsBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYJBees(on root: SCNNode) {
        if root.childNode(withName: "htEYJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTongsBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYJDew(on root: SCNNode) {
        if root.childNode(withName: "htEYJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTongsBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTongsBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTongsBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYJStone(on root: SCNNode) {
        if root.childNode(withName: "htEYJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTongsBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTongsBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTongsBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYJBase(on root: SCNNode) {
        if root.childNode(withName: "htEYJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTongsBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTongsBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTongsBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
