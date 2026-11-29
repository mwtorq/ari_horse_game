import SceneKit
import UIKit

/// Soft HT SoftRibbonCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOOBlooms(on: root)
        addIOOStems(on: root)
        addIOOLeaves(on: root)
        addIOOBees(on: root)
        addIOODew(on: root)
        addIOOGrass(on: root)
        addIOOButterfly(on: root)
        addIOOStone(on: root)
        addIOOSoil(on: root)
        addIOOCloth(on: root)
        addIOOBase(on: root)
        addIOOShadow(on: root)
        polishSoftRibbonCaseBarnMossCrestMaterials(on: root)
    }

    private static func addIOOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOOStems(on root: SCNNode) {
        if root.childNode(withName: "htIOOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOOBees(on root: SCNNode) {
        if root.childNode(withName: "htIOOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOODew(on root: SCNNode) {
        if root.childNode(withName: "htIOODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOOGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOOStone(on root: SCNNode) {
        if root.childNode(withName: "htIOOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOOSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRibbonCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOOCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRibbonCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOOBase(on root: SCNNode) {
        if root.childNode(withName: "htIOOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRibbonCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOOShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRibbonCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
