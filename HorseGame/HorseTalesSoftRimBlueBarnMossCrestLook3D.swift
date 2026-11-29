import SceneKit
import UIKit

/// Soft HT SoftRimBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHFBlooms(on: root)
        addKHFStems(on: root)
        addKHFLeaves(on: root)
        addKHFBees(on: root)
        addKHFDew(on: root)
        addKHFGrass(on: root)
        addKHFButterfly(on: root)
        addKHFStone(on: root)
        addKHFSoil(on: root)
        addKHFCloth(on: root)
        addKHFBase(on: root)
        addKHFShadow(on: root)
        polishSoftRimBlueBarnMossCrestMaterials(on: root)
    }

    private static func addKHFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHFStems(on root: SCNNode) {
        if root.childNode(withName: "htKHFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHFBees(on root: SCNNode) {
        if root.childNode(withName: "htKHFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHFDew(on root: SCNNode) {
        if root.childNode(withName: "htKHFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHFGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHFStone(on root: SCNNode) {
        if root.childNode(withName: "htKHFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHFSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRimBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHFCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRimBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHFBase(on root: SCNNode) {
        if root.childNode(withName: "htKHFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRimBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHFShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRimBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
