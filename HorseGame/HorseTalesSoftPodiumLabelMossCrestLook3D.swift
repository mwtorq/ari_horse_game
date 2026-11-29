import SceneKit
import UIKit

/// Soft HT SoftPodiumLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZBBlooms(on: root)
        addIZBStems(on: root)
        addIZBLeaves(on: root)
        addIZBBees(on: root)
        addIZBDew(on: root)
        addIZBGrass(on: root)
        addIZBButterfly(on: root)
        addIZBStone(on: root)
        addIZBSoil(on: root)
        addIZBCloth(on: root)
        addIZBBase(on: root)
        addIZBShadow(on: root)
        polishSoftPodiumLabelMossCrestMaterials(on: root)
    }

    private static func addIZBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZBStems(on root: SCNNode) {
        if root.childNode(withName: "htIZBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZBBees(on root: SCNNode) {
        if root.childNode(withName: "htIZBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZBDew(on root: SCNNode) {
        if root.childNode(withName: "htIZBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZBStone(on root: SCNNode) {
        if root.childNode(withName: "htIZBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPodiumLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPodiumLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZBBase(on root: SCNNode) {
        if root.childNode(withName: "htIZBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPodiumLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPodiumLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
