import SceneKit
import UIKit

/// Soft HT SoftEyeLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFBBlooms(on: root)
        addKFBStems(on: root)
        addKFBLeaves(on: root)
        addKFBBees(on: root)
        addKFBDew(on: root)
        addKFBGrass(on: root)
        addKFBButterfly(on: root)
        addKFBStone(on: root)
        addKFBSoil(on: root)
        addKFBCloth(on: root)
        addKFBBase(on: root)
        addKFBShadow(on: root)
        polishSoftEyeLabelMossCrestMaterials(on: root)
    }

    private static func addKFBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFBStems(on root: SCNNode) {
        if root.childNode(withName: "htKFBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFBBees(on root: SCNNode) {
        if root.childNode(withName: "htKFBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFBDew(on root: SCNNode) {
        if root.childNode(withName: "htKFBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFBGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFBStone(on root: SCNNode) {
        if root.childNode(withName: "htKFBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFBSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEyeLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFBCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEyeLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFBBase(on root: SCNNode) {
        if root.childNode(withName: "htKFBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEyeLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFBShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEyeLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
