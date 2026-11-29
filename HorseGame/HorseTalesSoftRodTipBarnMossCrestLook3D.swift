import SceneKit
import UIKit

/// Soft HT SoftRodTipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodTipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJFBlooms(on: root)
        addKJFStems(on: root)
        addKJFLeaves(on: root)
        addKJFBees(on: root)
        addKJFDew(on: root)
        addKJFGrass(on: root)
        addKJFButterfly(on: root)
        addKJFStone(on: root)
        addKJFSoil(on: root)
        addKJFCloth(on: root)
        addKJFBase(on: root)
        addKJFShadow(on: root)
        polishSoftRodTipBarnMossCrestMaterials(on: root)
    }

    private static func addKJFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodTipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJFStems(on root: SCNNode) {
        if root.childNode(withName: "htKJFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodTipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodTipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJFBees(on root: SCNNode) {
        if root.childNode(withName: "htKJFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodTipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJFDew(on root: SCNNode) {
        if root.childNode(withName: "htKJFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodTipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJFGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodTipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodTipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJFStone(on root: SCNNode) {
        if root.childNode(withName: "htKJFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodTipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJFSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRodTipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJFCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRodTipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJFBase(on root: SCNNode) {
        if root.childNode(withName: "htKJFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRodTipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJFShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRodTipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodTipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
