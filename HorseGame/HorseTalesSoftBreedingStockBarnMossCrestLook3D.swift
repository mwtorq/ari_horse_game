import SceneKit
import UIKit

/// Soft HT SoftBreedingStockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreedingStockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBOBlooms(on: root)
        addGBOStems(on: root)
        addGBOLeaves(on: root)
        addGBOBees(on: root)
        addGBODew(on: root)
        addGBOGrass(on: root)
        addGBOButterfly(on: root)
        addGBOStone(on: root)
        addGBOSoil(on: root)
        addGBOCloth(on: root)
        addGBOBase(on: root)
        addGBOShadow(on: root)
        polishSoftBreedingStockBarnMossCrestMaterials(on: root)
    }

    private static func addGBOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreedingStockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBOStems(on root: SCNNode) {
        if root.childNode(withName: "htGBOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreedingStockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreedingStockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBOBees(on root: SCNNode) {
        if root.childNode(withName: "htGBOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreedingStockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBODew(on root: SCNNode) {
        if root.childNode(withName: "htGBODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreedingStockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreedingStockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreedingStockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBOStone(on root: SCNNode) {
        if root.childNode(withName: "htGBOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreedingStockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreedingStockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreedingStockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBOBase(on root: SCNNode) {
        if root.childNode(withName: "htGBOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreedingStockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreedingStockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreedingStockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
