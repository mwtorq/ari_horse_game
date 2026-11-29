import SceneKit
import UIKit

/// Soft HT SoftStockShearsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStockShearsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEFBlooms(on: root)
        addCEFStems(on: root)
        addCEFLeaves(on: root)
        addCEFBees(on: root)
        addCEFDew(on: root)
        addCEFGrass(on: root)
        addCEFButterfly(on: root)
        addCEFStone(on: root)
        addCEFSoil(on: root)
        addCEFCloth(on: root)
        addCEFBase(on: root)
        addCEFShadow(on: root)
        polishSoftStockShearsMossCrestMaterials(on: root)
    }

    private static func addCEFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEFBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStockShearsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEFStems(on root: SCNNode) {
        if root.childNode(withName: "htCEFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEFStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStockShearsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEFLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStockShearsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEFBees(on root: SCNNode) {
        if root.childNode(withName: "htCEFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEFBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStockShearsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEFDew(on root: SCNNode) {
        if root.childNode(withName: "htCEFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEFDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStockShearsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEFGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStockShearsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEFButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStockShearsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEFStone(on root: SCNNode) {
        if root.childNode(withName: "htCEFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEFStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStockShearsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCEFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEFSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStockShearsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCEFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEFCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStockShearsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEFBase(on root: SCNNode) {
        if root.childNode(withName: "htCEFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEFBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStockShearsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEFShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStockShearsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStockShearsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
