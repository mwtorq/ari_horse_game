import SceneKit
import UIKit

/// Soft HT SoftRibbonShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOFBlooms(on: root)
        addIOFStems(on: root)
        addIOFLeaves(on: root)
        addIOFBees(on: root)
        addIOFDew(on: root)
        addIOFGrass(on: root)
        addIOFButterfly(on: root)
        addIOFStone(on: root)
        addIOFSoil(on: root)
        addIOFCloth(on: root)
        addIOFBase(on: root)
        addIOFShadow(on: root)
        polishSoftRibbonShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIOFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOFStems(on root: SCNNode) {
        if root.childNode(withName: "htIOFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOFBees(on root: SCNNode) {
        if root.childNode(withName: "htIOFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOFDew(on root: SCNNode) {
        if root.childNode(withName: "htIOFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOFStone(on root: SCNNode) {
        if root.childNode(withName: "htIOFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRibbonShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRibbonShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOFBase(on root: SCNNode) {
        if root.childNode(withName: "htIOFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRibbonShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRibbonShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
