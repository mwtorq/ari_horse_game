import SceneKit
import UIKit

/// Soft HT SoftBobbinSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEBBlooms(on: root)
        addKEBStems(on: root)
        addKEBLeaves(on: root)
        addKEBBees(on: root)
        addKEBDew(on: root)
        addKEBGrass(on: root)
        addKEBButterfly(on: root)
        addKEBStone(on: root)
        addKEBSoil(on: root)
        addKEBCloth(on: root)
        addKEBBase(on: root)
        addKEBShadow(on: root)
        polishSoftBobbinSignBarnMossCrestMaterials(on: root)
    }

    private static func addKEBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEBStems(on root: SCNNode) {
        if root.childNode(withName: "htKEBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEBBees(on root: SCNNode) {
        if root.childNode(withName: "htKEBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEBDew(on root: SCNNode) {
        if root.childNode(withName: "htKEBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEBGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEBStone(on root: SCNNode) {
        if root.childNode(withName: "htKEBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEBSoil(on root: SCNNode) {
        if root.childNode(withName: "htKEBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBobbinSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEBCloth(on root: SCNNode) {
        if root.childNode(withName: "htKEBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBobbinSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEBBase(on root: SCNNode) {
        if root.childNode(withName: "htKEBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBobbinSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEBShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBobbinSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
