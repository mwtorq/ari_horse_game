import SceneKit
import UIKit

/// Soft HT SoftCampChairMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCampChairMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTPBlooms(on: root)
        addDTPStems(on: root)
        addDTPLeaves(on: root)
        addDTPBees(on: root)
        addDTPDew(on: root)
        addDTPGrass(on: root)
        addDTPButterfly(on: root)
        addDTPStone(on: root)
        addDTPSoil(on: root)
        addDTPCloth(on: root)
        addDTPBase(on: root)
        addDTPShadow(on: root)
        polishSoftCampChairMossCrestMaterials(on: root)
    }

    private static func addDTPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCampChairMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTPStems(on root: SCNNode) {
        if root.childNode(withName: "htDTPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCampChairMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCampChairMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTPBees(on root: SCNNode) {
        if root.childNode(withName: "htDTPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCampChairMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTPDew(on root: SCNNode) {
        if root.childNode(withName: "htDTPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCampChairMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCampChairMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCampChairMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTPStone(on root: SCNNode) {
        if root.childNode(withName: "htDTPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCampChairMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCampChairMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCampChairMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTPBase(on root: SCNNode) {
        if root.childNode(withName: "htDTPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCampChairMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCampChairMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCampChairMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
