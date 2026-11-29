import SceneKit
import UIKit

/// Soft HT SoftCODetectorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCODetectorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBBBlooms(on: root)
        addEBBStems(on: root)
        addEBBLeaves(on: root)
        addEBBBees(on: root)
        addEBBDew(on: root)
        addEBBGrass(on: root)
        addEBBButterfly(on: root)
        addEBBStone(on: root)
        addEBBSoil(on: root)
        addEBBCloth(on: root)
        addEBBBase(on: root)
        addEBBShadow(on: root)
        polishSoftCODetectorMossCrestMaterials(on: root)
    }

    private static func addEBBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCODetectorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBBStems(on root: SCNNode) {
        if root.childNode(withName: "htEBBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCODetectorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCODetectorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBBBees(on root: SCNNode) {
        if root.childNode(withName: "htEBBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCODetectorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBBDew(on root: SCNNode) {
        if root.childNode(withName: "htEBBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCODetectorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBBGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCODetectorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCODetectorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBBStone(on root: SCNNode) {
        if root.childNode(withName: "htEBBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCODetectorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBBSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCODetectorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBBCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCODetectorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBBBase(on root: SCNNode) {
        if root.childNode(withName: "htEBBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCODetectorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBBShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCODetectorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCODetectorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
