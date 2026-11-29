import SceneKit
import UIKit

/// Soft HT SoftStockTrailerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStockTrailerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZRBlooms(on: root)
        addAZRStems(on: root)
        addAZRLeaves(on: root)
        addAZRBees(on: root)
        addAZRDew(on: root)
        addAZRGrass(on: root)
        addAZRButterfly(on: root)
        addAZRStone(on: root)
        addAZRSoil(on: root)
        addAZRCloth(on: root)
        addAZRBase(on: root)
        addAZRShadow(on: root)
        polishSoftStockTrailerMossCrestMaterials(on: root)
    }

    private static func addAZRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStockTrailerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZRStems(on root: SCNNode) {
        if root.childNode(withName: "htAZRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStockTrailerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStockTrailerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZRBees(on root: SCNNode) {
        if root.childNode(withName: "htAZRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStockTrailerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZRDew(on root: SCNNode) {
        if root.childNode(withName: "htAZRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStockTrailerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZRGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStockTrailerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStockTrailerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZRStone(on root: SCNNode) {
        if root.childNode(withName: "htAZRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStockTrailerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZRSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStockTrailerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZRCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStockTrailerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZRBase(on root: SCNNode) {
        if root.childNode(withName: "htAZRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStockTrailerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZRShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStockTrailerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStockTrailerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
