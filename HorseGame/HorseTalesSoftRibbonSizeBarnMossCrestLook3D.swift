import SceneKit
import UIKit

/// Soft HT SoftRibbonSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIODBlooms(on: root)
        addIODStems(on: root)
        addIODLeaves(on: root)
        addIODBees(on: root)
        addIODDew(on: root)
        addIODGrass(on: root)
        addIODButterfly(on: root)
        addIODStone(on: root)
        addIODSoil(on: root)
        addIODCloth(on: root)
        addIODBase(on: root)
        addIODShadow(on: root)
        polishSoftRibbonSizeBarnMossCrestMaterials(on: root)
    }

    private static func addIODBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIODBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIODBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIODStems(on root: SCNNode) {
        if root.childNode(withName: "htIODStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIODStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIODLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIODLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIODLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIODBees(on root: SCNNode) {
        if root.childNode(withName: "htIODBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIODBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIODDew(on root: SCNNode) {
        if root.childNode(withName: "htIODDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIODDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIODGrass(on root: SCNNode) {
        if root.childNode(withName: "htIODGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIODGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIODButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIODButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIODButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIODStone(on root: SCNNode) {
        if root.childNode(withName: "htIODStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIODStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIODSoil(on root: SCNNode) {
        if root.childNode(withName: "htIODSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIODSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRibbonSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIODCloth(on root: SCNNode) {
        if root.childNode(withName: "htIODCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIODCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRibbonSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIODBase(on root: SCNNode) {
        if root.childNode(withName: "htIODBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIODBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRibbonSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIODShadow(on root: SCNNode) {
        if root.childNode(withName: "htIODShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIODShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRibbonSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
