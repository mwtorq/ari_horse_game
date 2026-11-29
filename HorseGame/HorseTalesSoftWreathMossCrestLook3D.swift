import SceneKit
import UIKit

/// Soft HT SoftWreathMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCyjBlooms(on: root)
        addCyjStems(on: root)
        addCyjLeaves(on: root)
        addCyjBees(on: root)
        addCyjDew(on: root)
        addCyjGrass(on: root)
        addCyjButterfly(on: root)
        addCyjStone(on: root)
        addCyjSoil(on: root)
        addCyjCloth(on: root)
        addCyjBase(on: root)
        addCyjShadow(on: root)
        polishSoftWreathMossCrestMaterials(on: root)
    }

    private static func addCyjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCyjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyjBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCyjStems(on root: SCNNode) {
        if root.childNode(withName: "htCyjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyjStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCyjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCyjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyjLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCyjBees(on root: SCNNode) {
        if root.childNode(withName: "htCyjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyjBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCyjDew(on root: SCNNode) {
        if root.childNode(withName: "htCyjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyjDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCyjGrass(on root: SCNNode) {
        if root.childNode(withName: "htCyjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyjGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCyjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCyjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyjButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCyjStone(on root: SCNNode) {
        if root.childNode(withName: "htCyjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyjStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCyjSoil(on root: SCNNode) {
        if root.childNode(withName: "htCyjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyjSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCyjCloth(on root: SCNNode) {
        if root.childNode(withName: "htCyjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyjCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCyjBase(on root: SCNNode) {
        if root.childNode(withName: "htCyjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyjBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCyjShadow(on root: SCNNode) {
        if root.childNode(withName: "htCyjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCyjShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWreathMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
