import SceneKit
import UIKit

/// Soft HT SoftShaftTugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftTugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYBBlooms(on: root)
        addBYBStems(on: root)
        addBYBLeaves(on: root)
        addBYBBees(on: root)
        addBYBDew(on: root)
        addBYBGrass(on: root)
        addBYBButterfly(on: root)
        addBYBStone(on: root)
        addBYBSoil(on: root)
        addBYBCloth(on: root)
        addBYBBase(on: root)
        addBYBShadow(on: root)
        polishSoftShaftTugMossCrestMaterials(on: root)
    }

    private static func addBYBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYBBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftTugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYBStems(on root: SCNNode) {
        if root.childNode(withName: "htBYBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYBStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftTugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYBLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftTugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYBBees(on root: SCNNode) {
        if root.childNode(withName: "htBYBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYBBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftTugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYBDew(on root: SCNNode) {
        if root.childNode(withName: "htBYBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYBDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftTugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYBGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftTugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYBButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftTugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYBStone(on root: SCNNode) {
        if root.childNode(withName: "htBYBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYBStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftTugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYBSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShaftTugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYBCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShaftTugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYBBase(on root: SCNNode) {
        if root.childNode(withName: "htBYBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYBBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShaftTugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYBShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShaftTugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftTugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
