import SceneKit
import UIKit

/// Soft HT SoftCampChairBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCampChairBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVKBlooms(on: root)
        addFVKStems(on: root)
        addFVKLeaves(on: root)
        addFVKBees(on: root)
        addFVKDew(on: root)
        addFVKGrass(on: root)
        addFVKButterfly(on: root)
        addFVKStone(on: root)
        addFVKSoil(on: root)
        addFVKCloth(on: root)
        addFVKBase(on: root)
        addFVKShadow(on: root)
        polishSoftCampChairBarnMossCrestMaterials(on: root)
    }

    private static func addFVKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCampChairBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVKStems(on root: SCNNode) {
        if root.childNode(withName: "htFVKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCampChairBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCampChairBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVKBees(on root: SCNNode) {
        if root.childNode(withName: "htFVKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCampChairBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVKDew(on root: SCNNode) {
        if root.childNode(withName: "htFVKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCampChairBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCampChairBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCampChairBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVKStone(on root: SCNNode) {
        if root.childNode(withName: "htFVKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCampChairBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCampChairBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCampChairBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVKBase(on root: SCNNode) {
        if root.childNode(withName: "htFVKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCampChairBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCampChairBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCampChairBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
