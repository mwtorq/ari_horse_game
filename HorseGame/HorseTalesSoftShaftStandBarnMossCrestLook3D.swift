import SceneKit
import UIKit

/// Soft HT SoftShaftStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHBBlooms(on: root)
        addKHBStems(on: root)
        addKHBLeaves(on: root)
        addKHBBees(on: root)
        addKHBDew(on: root)
        addKHBGrass(on: root)
        addKHBButterfly(on: root)
        addKHBStone(on: root)
        addKHBSoil(on: root)
        addKHBCloth(on: root)
        addKHBBase(on: root)
        addKHBShadow(on: root)
        polishSoftShaftStandBarnMossCrestMaterials(on: root)
    }

    private static func addKHBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHBStems(on root: SCNNode) {
        if root.childNode(withName: "htKHBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHBBees(on root: SCNNode) {
        if root.childNode(withName: "htKHBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHBDew(on root: SCNNode) {
        if root.childNode(withName: "htKHBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHBGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHBStone(on root: SCNNode) {
        if root.childNode(withName: "htKHBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHBSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaftStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHBCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaftStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHBBase(on root: SCNNode) {
        if root.childNode(withName: "htKHBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaftStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHBShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaftStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
