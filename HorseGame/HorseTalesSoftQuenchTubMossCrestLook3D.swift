import SceneKit
import UIKit

/// Soft HT SoftQuenchTubMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuenchTubMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNibBlooms(on: root)
        addNibStems(on: root)
        addNibLeaves(on: root)
        addNibBees(on: root)
        addNibDew(on: root)
        addNibGrass(on: root)
        addNibButterfly(on: root)
        addNibStone(on: root)
        addNibSoil(on: root)
        addNibCloth(on: root)
        addNibBase(on: root)
        addNibShadow(on: root)
        polishSoftQuenchTubMossCrestMaterials(on: root)
    }

    private static func addNibBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNibBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNibBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuenchTubMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNibStems(on root: SCNNode) {
        if root.childNode(withName: "htNibStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNibStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuenchTubMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNibLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNibLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNibLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuenchTubMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNibBees(on root: SCNNode) {
        if root.childNode(withName: "htNibBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNibBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuenchTubMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNibDew(on root: SCNNode) {
        if root.childNode(withName: "htNibDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNibDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuenchTubMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNibGrass(on root: SCNNode) {
        if root.childNode(withName: "htNibGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNibGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuenchTubMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNibButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNibButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNibButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuenchTubMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNibStone(on root: SCNNode) {
        if root.childNode(withName: "htNibStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNibStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuenchTubMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNibSoil(on root: SCNNode) {
        if root.childNode(withName: "htNibSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNibSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softQuenchTubMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNibCloth(on root: SCNNode) {
        if root.childNode(withName: "htNibCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNibCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softQuenchTubMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNibBase(on root: SCNNode) {
        if root.childNode(withName: "htNibBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNibBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softQuenchTubMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNibShadow(on root: SCNNode) {
        if root.childNode(withName: "htNibShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNibShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softQuenchTubMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuenchTubMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
