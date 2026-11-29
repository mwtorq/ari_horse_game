import SceneKit
import UIKit

/// Soft HT SoftReinSplitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinSplitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUFBlooms(on: root)
        addHUFStems(on: root)
        addHUFLeaves(on: root)
        addHUFBees(on: root)
        addHUFDew(on: root)
        addHUFGrass(on: root)
        addHUFButterfly(on: root)
        addHUFStone(on: root)
        addHUFSoil(on: root)
        addHUFCloth(on: root)
        addHUFBase(on: root)
        addHUFShadow(on: root)
        polishSoftReinSplitMossCrestMaterials(on: root)
    }

    private static func addHUFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinSplitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUFStems(on root: SCNNode) {
        if root.childNode(withName: "htHUFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinSplitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinSplitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUFBees(on root: SCNNode) {
        if root.childNode(withName: "htHUFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinSplitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUFDew(on root: SCNNode) {
        if root.childNode(withName: "htHUFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinSplitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinSplitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinSplitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUFStone(on root: SCNNode) {
        if root.childNode(withName: "htHUFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinSplitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReinSplitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReinSplitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUFBase(on root: SCNNode) {
        if root.childNode(withName: "htHUFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReinSplitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReinSplitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinSplitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
