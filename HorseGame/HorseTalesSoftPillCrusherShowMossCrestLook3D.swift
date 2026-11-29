import SceneKit
import UIKit

/// Soft HT SoftPillCrusherShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPillCrusherShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBFBlooms(on: root)
        addGBFStems(on: root)
        addGBFLeaves(on: root)
        addGBFBees(on: root)
        addGBFDew(on: root)
        addGBFGrass(on: root)
        addGBFButterfly(on: root)
        addGBFStone(on: root)
        addGBFSoil(on: root)
        addGBFCloth(on: root)
        addGBFBase(on: root)
        addGBFShadow(on: root)
        polishSoftPillCrusherShowMossCrestMaterials(on: root)
    }

    private static func addGBFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPillCrusherShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBFStems(on root: SCNNode) {
        if root.childNode(withName: "htGBFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPillCrusherShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPillCrusherShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBFBees(on root: SCNNode) {
        if root.childNode(withName: "htGBFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPillCrusherShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBFDew(on root: SCNNode) {
        if root.childNode(withName: "htGBFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPillCrusherShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPillCrusherShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPillCrusherShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBFStone(on root: SCNNode) {
        if root.childNode(withName: "htGBFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPillCrusherShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPillCrusherShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPillCrusherShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBFBase(on root: SCNNode) {
        if root.childNode(withName: "htGBFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPillCrusherShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPillCrusherShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPillCrusherShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
