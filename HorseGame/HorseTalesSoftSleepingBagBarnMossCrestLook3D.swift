import SceneKit
import UIKit

/// Soft HT SoftSleepingBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSleepingBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWBBlooms(on: root)
        addFWBStems(on: root)
        addFWBLeaves(on: root)
        addFWBBees(on: root)
        addFWBDew(on: root)
        addFWBGrass(on: root)
        addFWBButterfly(on: root)
        addFWBStone(on: root)
        addFWBSoil(on: root)
        addFWBCloth(on: root)
        addFWBBase(on: root)
        addFWBShadow(on: root)
        polishSoftSleepingBagBarnMossCrestMaterials(on: root)
    }

    private static func addFWBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSleepingBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWBStems(on root: SCNNode) {
        if root.childNode(withName: "htFWBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSleepingBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSleepingBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWBBees(on root: SCNNode) {
        if root.childNode(withName: "htFWBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSleepingBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWBDew(on root: SCNNode) {
        if root.childNode(withName: "htFWBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSleepingBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSleepingBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSleepingBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWBStone(on root: SCNNode) {
        if root.childNode(withName: "htFWBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSleepingBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSleepingBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSleepingBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWBBase(on root: SCNNode) {
        if root.childNode(withName: "htFWBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSleepingBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSleepingBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSleepingBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
