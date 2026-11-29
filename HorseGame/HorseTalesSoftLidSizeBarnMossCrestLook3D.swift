import SceneKit
import UIKit

/// Soft HT SoftLidSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKAFBlooms(on: root)
        addKAFStems(on: root)
        addKAFLeaves(on: root)
        addKAFBees(on: root)
        addKAFDew(on: root)
        addKAFGrass(on: root)
        addKAFButterfly(on: root)
        addKAFStone(on: root)
        addKAFSoil(on: root)
        addKAFCloth(on: root)
        addKAFBase(on: root)
        addKAFShadow(on: root)
        polishSoftLidSizeBarnMossCrestMaterials(on: root)
    }

    private static func addKAFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKAFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAFStems(on root: SCNNode) {
        if root.childNode(withName: "htKAFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKAFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKAFBees(on root: SCNNode) {
        if root.childNode(withName: "htKAFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAFDew(on root: SCNNode) {
        if root.childNode(withName: "htKAFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKAFGrass(on root: SCNNode) {
        if root.childNode(withName: "htKAFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKAFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKAFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAFStone(on root: SCNNode) {
        if root.childNode(withName: "htKAFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAFSoil(on root: SCNNode) {
        if root.childNode(withName: "htKAFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLidSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAFCloth(on root: SCNNode) {
        if root.childNode(withName: "htKAFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLidSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAFBase(on root: SCNNode) {
        if root.childNode(withName: "htKAFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLidSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAFShadow(on root: SCNNode) {
        if root.childNode(withName: "htKAFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLidSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
