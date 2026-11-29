import SceneKit
import UIKit

/// Soft HT SoftCherimoyaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCherimoyaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addANIBlooms(on: root)
        addANIStems(on: root)
        addANILeaves(on: root)
        addANIBees(on: root)
        addANIDew(on: root)
        addANIGrass(on: root)
        addANIButterfly(on: root)
        addANIStone(on: root)
        addANISoil(on: root)
        addANICloth(on: root)
        addANIBase(on: root)
        addANIShadow(on: root)
        polishSoftCherimoyaRowMossCrestMaterials(on: root)
    }

    private static func addANIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htANIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCherimoyaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANIStems(on root: SCNNode) {
        if root.childNode(withName: "htANIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCherimoyaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANILeaves(on root: SCNNode) {
        if root.childNode(withName: "htANILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCherimoyaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addANIBees(on root: SCNNode) {
        if root.childNode(withName: "htANIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCherimoyaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANIDew(on root: SCNNode) {
        if root.childNode(withName: "htANIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCherimoyaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addANIGrass(on root: SCNNode) {
        if root.childNode(withName: "htANIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCherimoyaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addANIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htANIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCherimoyaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addANIStone(on root: SCNNode) {
        if root.childNode(withName: "htANIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCherimoyaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addANISoil(on root: SCNNode) {
        if root.childNode(withName: "htANISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCherimoyaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANICloth(on root: SCNNode) {
        if root.childNode(withName: "htANICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCherimoyaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANIBase(on root: SCNNode) {
        if root.childNode(withName: "htANIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCherimoyaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addANIShadow(on root: SCNNode) {
        if root.childNode(withName: "htANIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htANIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCherimoyaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCherimoyaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
