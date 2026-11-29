import SceneKit
import UIKit

/// Soft HT SoftColletSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftColletSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEJBlooms(on: root)
        addDEJStems(on: root)
        addDEJLeaves(on: root)
        addDEJBees(on: root)
        addDEJDew(on: root)
        addDEJGrass(on: root)
        addDEJButterfly(on: root)
        addDEJStone(on: root)
        addDEJSoil(on: root)
        addDEJCloth(on: root)
        addDEJBase(on: root)
        addDEJShadow(on: root)
        polishSoftColletSetMossCrestMaterials(on: root)
    }

    private static func addDEJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEJBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softColletSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEJStems(on root: SCNNode) {
        if root.childNode(withName: "htDEJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEJStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softColletSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEJLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softColletSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEJBees(on root: SCNNode) {
        if root.childNode(withName: "htDEJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEJBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softColletSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEJDew(on root: SCNNode) {
        if root.childNode(withName: "htDEJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEJDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softColletSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEJGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softColletSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEJButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softColletSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEJStone(on root: SCNNode) {
        if root.childNode(withName: "htDEJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEJStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softColletSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDEJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEJSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softColletSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDEJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEJCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softColletSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEJBase(on root: SCNNode) {
        if root.childNode(withName: "htDEJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEJBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softColletSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEJShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softColletSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftColletSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
