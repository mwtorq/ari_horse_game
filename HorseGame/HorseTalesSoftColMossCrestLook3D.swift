import SceneKit
import UIKit

/// Soft HT SoftColMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftColMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVkwBlooms(on: root)
        addVkwStems(on: root)
        addVkwLeaves(on: root)
        addVkwBees(on: root)
        addVkwDew(on: root)
        addVkwGrass(on: root)
        addVkwButterfly(on: root)
        addVkwStone(on: root)
        addVkwSoil(on: root)
        addVkwCloth(on: root)
        addVkwBase(on: root)
        addVkwShadow(on: root)
        polishSoftColMossCrestMaterials(on: root)
    }

    private static func addVkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softColMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVkwStems(on root: SCNNode) {
        if root.childNode(withName: "htVkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softColMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softColMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVkwBees(on root: SCNNode) {
        if root.childNode(withName: "htVkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softColMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVkwDew(on root: SCNNode) {
        if root.childNode(withName: "htVkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softColMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htVkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softColMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softColMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVkwStone(on root: SCNNode) {
        if root.childNode(withName: "htVkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softColMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htVkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softColMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htVkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softColMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVkwBase(on root: SCNNode) {
        if root.childNode(withName: "htVkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softColMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htVkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVkwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softColMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftColMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
