import SceneKit
import UIKit

/// Soft HT SoftPintoBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPintoBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABIBlooms(on: root)
        addABIStems(on: root)
        addABILeaves(on: root)
        addABIBees(on: root)
        addABIDew(on: root)
        addABIGrass(on: root)
        addABIButterfly(on: root)
        addABIStone(on: root)
        addABISoil(on: root)
        addABICloth(on: root)
        addABIBase(on: root)
        addABIShadow(on: root)
        polishSoftPintoBeanMossCrestMaterials(on: root)
    }

    private static func addABIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPintoBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABIStems(on root: SCNNode) {
        if root.childNode(withName: "htABIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPintoBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABILeaves(on root: SCNNode) {
        if root.childNode(withName: "htABILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPintoBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABIBees(on root: SCNNode) {
        if root.childNode(withName: "htABIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPintoBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABIDew(on root: SCNNode) {
        if root.childNode(withName: "htABIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPintoBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABIGrass(on root: SCNNode) {
        if root.childNode(withName: "htABIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPintoBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPintoBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABIStone(on root: SCNNode) {
        if root.childNode(withName: "htABIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPintoBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABISoil(on root: SCNNode) {
        if root.childNode(withName: "htABISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPintoBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABICloth(on root: SCNNode) {
        if root.childNode(withName: "htABICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPintoBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABIBase(on root: SCNNode) {
        if root.childNode(withName: "htABIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPintoBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABIShadow(on root: SCNNode) {
        if root.childNode(withName: "htABIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPintoBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPintoBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
