import SceneKit
import UIKit

/// Soft HT SoftCocktailShakerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCocktailShakerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXSBlooms(on: root)
        addDXSStems(on: root)
        addDXSLeaves(on: root)
        addDXSBees(on: root)
        addDXSDew(on: root)
        addDXSGrass(on: root)
        addDXSButterfly(on: root)
        addDXSStone(on: root)
        addDXSSoil(on: root)
        addDXSCloth(on: root)
        addDXSBase(on: root)
        addDXSShadow(on: root)
        polishSoftCocktailShakerMossCrestMaterials(on: root)
    }

    private static func addDXSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCocktailShakerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXSStems(on root: SCNNode) {
        if root.childNode(withName: "htDXSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCocktailShakerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCocktailShakerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXSBees(on root: SCNNode) {
        if root.childNode(withName: "htDXSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCocktailShakerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXSDew(on root: SCNNode) {
        if root.childNode(withName: "htDXSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCocktailShakerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCocktailShakerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCocktailShakerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXSStone(on root: SCNNode) {
        if root.childNode(withName: "htDXSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCocktailShakerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCocktailShakerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCocktailShakerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXSBase(on root: SCNNode) {
        if root.childNode(withName: "htDXSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCocktailShakerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCocktailShakerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCocktailShakerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
