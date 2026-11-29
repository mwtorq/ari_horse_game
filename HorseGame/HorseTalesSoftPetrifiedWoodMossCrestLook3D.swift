import SceneKit
import UIKit

/// Soft HT SoftPetrifiedWoodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPetrifiedWoodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQeiBlooms(on: root)
        addQeiStems(on: root)
        addQeiLeaves(on: root)
        addQeiBees(on: root)
        addQeiDew(on: root)
        addQeiGrass(on: root)
        addQeiButterfly(on: root)
        addQeiStone(on: root)
        addQeiSoil(on: root)
        addQeiCloth(on: root)
        addQeiBase(on: root)
        addQeiShadow(on: root)
        polishSoftPetrifiedWoodMossCrestMaterials(on: root)
    }

    private static func addQeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPetrifiedWoodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQeiStems(on root: SCNNode) {
        if root.childNode(withName: "htQeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPetrifiedWoodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPetrifiedWoodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQeiBees(on root: SCNNode) {
        if root.childNode(withName: "htQeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPetrifiedWoodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQeiDew(on root: SCNNode) {
        if root.childNode(withName: "htQeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPetrifiedWoodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htQeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPetrifiedWoodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPetrifiedWoodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQeiStone(on root: SCNNode) {
        if root.childNode(withName: "htQeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPetrifiedWoodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htQeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPetrifiedWoodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htQeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPetrifiedWoodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQeiBase(on root: SCNNode) {
        if root.childNode(withName: "htQeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPetrifiedWoodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htQeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQeiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPetrifiedWoodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPetrifiedWoodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
