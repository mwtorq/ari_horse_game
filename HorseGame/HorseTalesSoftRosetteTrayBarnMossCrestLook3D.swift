import SceneKit
import UIKit

/// Soft HT SoftRosetteTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISKBlooms(on: root)
        addISKStems(on: root)
        addISKLeaves(on: root)
        addISKBees(on: root)
        addISKDew(on: root)
        addISKGrass(on: root)
        addISKButterfly(on: root)
        addISKStone(on: root)
        addISKSoil(on: root)
        addISKCloth(on: root)
        addISKBase(on: root)
        addISKShadow(on: root)
        polishSoftRosetteTrayBarnMossCrestMaterials(on: root)
    }

    private static func addISKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISKStems(on root: SCNNode) {
        if root.childNode(withName: "htISKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISKBees(on root: SCNNode) {
        if root.childNode(withName: "htISKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISKDew(on root: SCNNode) {
        if root.childNode(withName: "htISKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISKGrass(on root: SCNNode) {
        if root.childNode(withName: "htISKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISKStone(on root: SCNNode) {
        if root.childNode(withName: "htISKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISKSoil(on root: SCNNode) {
        if root.childNode(withName: "htISKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosetteTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISKCloth(on root: SCNNode) {
        if root.childNode(withName: "htISKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosetteTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISKBase(on root: SCNNode) {
        if root.childNode(withName: "htISKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosetteTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISKShadow(on root: SCNNode) {
        if root.childNode(withName: "htISKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosetteTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
