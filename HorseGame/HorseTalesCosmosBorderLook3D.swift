import SceneKit
import UIKit

/// Soft HT CosmosBorder accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCosmosBorderLook3D {

    static func applyAll(on root: SCNNode) {
        addCosBlooms(on: root)
        addCosStems(on: root)
        addCosLeaves(on: root)
        addCosBees(on: root)
        addCosDew(on: root)
        addCosGrass(on: root)
        addCosButterfly(on: root)
        addCosStone(on: root)
        addCosSoil(on: root)
        addCosCloth(on: root)
        addCosBase(on: root)
        addCosShadow(on: root)
        polishCosmosBorderMaterials(on: root)
    }

    private static func addCosBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCosBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCosBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.cosmosBorderBloom(index: i)
            b.position = SCNVector3(p.x + 1.1 + Float(i % 4) * 0.12, 0.2, p.z + -0.6 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCosStems(on root: SCNNode) {
        if root.childNode(withName: "htCosStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCosStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let s = GeometryKit3D.cosmosBorderStem(index: i)
            s.position = SCNVector3(p.x + 1.1 + Float(i % 4) * 0.12, 0.1, p.z + -0.6 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addCosLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCosLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCosLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.cosmosBorderLeaf(index: i)
            l.position = SCNVector3(p.x + 1.05 + Float(i) * 0.12, 0.08, p.z + -0.65)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCosBees(on root: SCNNode) {
        if root.childNode(withName: "htCosBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCosBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.cosmosBorderBee(index: i)
            b.position = SCNVector3(p.x + 1.2000000000000002 + Float(i) * 0.12, 0.35, p.z + -0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCosDew(on root: SCNNode) {
        if root.childNode(withName: "htCosDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCosDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.cosmosBorderDew(index: i)
            d.position = SCNVector3(p.x + 1.1500000000000001 + Float(i) * 0.08, 0.18, p.z + -0.5499999999999999)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCosGrass(on root: SCNNode) {
        if root.childNode(withName: "htCosGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCosGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.cosmosBorderGrass(index: i)
            g.position = SCNVector3(p.x + 1.0 + Float(i) * 0.1, 0.1, p.z + -0.7)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCosButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCosButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCosButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.cosmosBorderButterfly(index: i)
            b.position = SCNVector3(p.x + 1.25 + Float(i) * 0.2, 0.4, p.z + -0.44999999999999996)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCosStone(on root: SCNNode) {
        if root.childNode(withName: "htCosStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCosStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.cosmosBorderStone(index: i)
            s.position = SCNVector3(p.x + 0.9500000000000001 + Float(i) * 0.18, 0.05, p.z + -0.44999999999999996)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addCosSoil(on root: SCNNode) {
        if root.childNode(withName: "htCosSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCosSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.cosmosBorderSoil()
        s.position = SCNVector3(p.x + 1.25, 0.03, p.z + -0.5499999999999999)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addCosCloth(on root: SCNNode) {
        if root.childNode(withName: "htCosCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCosCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.cosmosBorderCloth()
        c.position = SCNVector3(p.x + 1.25, 0.04, p.z + -0.5499999999999999)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCosBase(on root: SCNNode) {
        if root.childNode(withName: "htCosBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCosBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.cosmosBorderBase()
        b.position = SCNVector3(p.x + 1.25, 0.01, p.z + -0.5499999999999999)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCosShadow(on root: SCNNode) {
        if root.childNode(withName: "htCosShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCosShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.cosmosBorderShadow()
        sh.position = SCNVector3(p.x + 1.25, 0.005, p.z + -0.5499999999999999)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCosmosBorderMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
