import SceneKit
import UIKit

/// Soft HT SoftAster accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAsterLook3D {

    static func applyAll(on root: SCNNode) {
        addAstBlooms(on: root)
        addAstStems(on: root)
        addAstLeaves(on: root)
        addAstBees(on: root)
        addAstDew(on: root)
        addAstGrass(on: root)
        addAstButterfly(on: root)
        addAstStone(on: root)
        addAstSoil(on: root)
        addAstCloth(on: root)
        addAstBase(on: root)
        addAstShadow(on: root)
        polishSoftAsterMaterials(on: root)
    }

    private static func addAstBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAstBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAstBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAsterBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAstStems(on root: SCNNode) {
        if root.childNode(withName: "htAstStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAstStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAsterStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAstLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAstLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAstLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAsterLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAstBees(on root: SCNNode) {
        if root.childNode(withName: "htAstBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAstBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAsterBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAstDew(on root: SCNNode) {
        if root.childNode(withName: "htAstDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAstDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAsterDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAstGrass(on root: SCNNode) {
        if root.childNode(withName: "htAstGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAstGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAsterGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAstButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAstButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAstButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAsterButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAstStone(on root: SCNNode) {
        if root.childNode(withName: "htAstStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAstStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAsterStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAstSoil(on root: SCNNode) {
        if root.childNode(withName: "htAstSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAstSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAsterSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAstCloth(on root: SCNNode) {
        if root.childNode(withName: "htAstCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAstCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAsterCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAstBase(on root: SCNNode) {
        if root.childNode(withName: "htAstBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAstBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAsterBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAstShadow(on root: SCNNode) {
        if root.childNode(withName: "htAstShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAstShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAsterShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAsterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
