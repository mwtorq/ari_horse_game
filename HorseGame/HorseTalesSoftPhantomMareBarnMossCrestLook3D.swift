import SceneKit
import UIKit

/// Soft HT SoftPhantomMareBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPhantomMareBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBRBlooms(on: root)
        addGBRStems(on: root)
        addGBRLeaves(on: root)
        addGBRBees(on: root)
        addGBRDew(on: root)
        addGBRGrass(on: root)
        addGBRButterfly(on: root)
        addGBRStone(on: root)
        addGBRSoil(on: root)
        addGBRCloth(on: root)
        addGBRBase(on: root)
        addGBRShadow(on: root)
        polishSoftPhantomMareBarnMossCrestMaterials(on: root)
    }

    private static func addGBRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPhantomMareBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBRStems(on root: SCNNode) {
        if root.childNode(withName: "htGBRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPhantomMareBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPhantomMareBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBRBees(on root: SCNNode) {
        if root.childNode(withName: "htGBRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPhantomMareBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBRDew(on root: SCNNode) {
        if root.childNode(withName: "htGBRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPhantomMareBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPhantomMareBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPhantomMareBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBRStone(on root: SCNNode) {
        if root.childNode(withName: "htGBRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPhantomMareBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPhantomMareBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPhantomMareBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBRBase(on root: SCNNode) {
        if root.childNode(withName: "htGBRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPhantomMareBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPhantomMareBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPhantomMareBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
