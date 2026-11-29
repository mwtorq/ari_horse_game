import SceneKit
import UIKit

/// Soft HT SoftRibbonWhiteBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonWhiteBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINRBlooms(on: root)
        addINRStems(on: root)
        addINRLeaves(on: root)
        addINRBees(on: root)
        addINRDew(on: root)
        addINRGrass(on: root)
        addINRButterfly(on: root)
        addINRStone(on: root)
        addINRSoil(on: root)
        addINRCloth(on: root)
        addINRBase(on: root)
        addINRShadow(on: root)
        polishSoftRibbonWhiteBarnMossCrestMaterials(on: root)
    }

    private static func addINRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonWhiteBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINRStems(on root: SCNNode) {
        if root.childNode(withName: "htINRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonWhiteBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonWhiteBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINRBees(on root: SCNNode) {
        if root.childNode(withName: "htINRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonWhiteBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINRDew(on root: SCNNode) {
        if root.childNode(withName: "htINRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonWhiteBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINRGrass(on root: SCNNode) {
        if root.childNode(withName: "htINRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonWhiteBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonWhiteBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINRStone(on root: SCNNode) {
        if root.childNode(withName: "htINRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonWhiteBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINRSoil(on root: SCNNode) {
        if root.childNode(withName: "htINRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRibbonWhiteBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINRCloth(on root: SCNNode) {
        if root.childNode(withName: "htINRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRibbonWhiteBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINRBase(on root: SCNNode) {
        if root.childNode(withName: "htINRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRibbonWhiteBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINRShadow(on root: SCNNode) {
        if root.childNode(withName: "htINRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRibbonWhiteBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonWhiteBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
