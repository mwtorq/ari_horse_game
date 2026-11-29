import SceneKit
import UIKit

/// Soft HT SoftEdgeBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJRBlooms(on: root)
        addKJRStems(on: root)
        addKJRLeaves(on: root)
        addKJRBees(on: root)
        addKJRDew(on: root)
        addKJRGrass(on: root)
        addKJRButterfly(on: root)
        addKJRStone(on: root)
        addKJRSoil(on: root)
        addKJRCloth(on: root)
        addKJRBase(on: root)
        addKJRShadow(on: root)
        polishSoftEdgeBlueBarnMossCrestMaterials(on: root)
    }

    private static func addKJRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJRStems(on root: SCNNode) {
        if root.childNode(withName: "htKJRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJRBees(on root: SCNNode) {
        if root.childNode(withName: "htKJRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJRDew(on root: SCNNode) {
        if root.childNode(withName: "htKJRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJRGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJRStone(on root: SCNNode) {
        if root.childNode(withName: "htKJRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJRSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEdgeBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJRCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEdgeBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJRBase(on root: SCNNode) {
        if root.childNode(withName: "htKJRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEdgeBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJRShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEdgeBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
