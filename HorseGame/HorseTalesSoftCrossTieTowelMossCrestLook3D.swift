import SceneKit
import UIKit

/// Soft HT SoftCrossTieTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDJBlooms(on: root)
        addHDJStems(on: root)
        addHDJLeaves(on: root)
        addHDJBees(on: root)
        addHDJDew(on: root)
        addHDJGrass(on: root)
        addHDJButterfly(on: root)
        addHDJStone(on: root)
        addHDJSoil(on: root)
        addHDJCloth(on: root)
        addHDJBase(on: root)
        addHDJShadow(on: root)
        polishSoftCrossTieTowelMossCrestMaterials(on: root)
    }

    private static func addHDJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDJStems(on root: SCNNode) {
        if root.childNode(withName: "htHDJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDJBees(on root: SCNNode) {
        if root.childNode(withName: "htHDJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDJDew(on root: SCNNode) {
        if root.childNode(withName: "htHDJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDJStone(on root: SCNNode) {
        if root.childNode(withName: "htHDJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrossTieTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrossTieTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDJBase(on root: SCNNode) {
        if root.childNode(withName: "htHDJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrossTieTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCrossTieTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
