import SceneKit
import UIKit

/// Soft HT SoftLidPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKAWBlooms(on: root)
        addKAWStems(on: root)
        addKAWLeaves(on: root)
        addKAWBees(on: root)
        addKAWDew(on: root)
        addKAWGrass(on: root)
        addKAWButterfly(on: root)
        addKAWStone(on: root)
        addKAWSoil(on: root)
        addKAWCloth(on: root)
        addKAWBase(on: root)
        addKAWShadow(on: root)
        polishSoftLidPinBarnMossCrestMaterials(on: root)
    }

    private static func addKAWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKAWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAWStems(on root: SCNNode) {
        if root.childNode(withName: "htKAWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKAWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKAWBees(on root: SCNNode) {
        if root.childNode(withName: "htKAWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAWDew(on root: SCNNode) {
        if root.childNode(withName: "htKAWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKAWGrass(on root: SCNNode) {
        if root.childNode(withName: "htKAWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKAWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKAWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAWStone(on root: SCNNode) {
        if root.childNode(withName: "htKAWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAWSoil(on root: SCNNode) {
        if root.childNode(withName: "htKAWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLidPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAWCloth(on root: SCNNode) {
        if root.childNode(withName: "htKAWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLidPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAWBase(on root: SCNNode) {
        if root.childNode(withName: "htKAWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLidPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAWShadow(on root: SCNNode) {
        if root.childNode(withName: "htKAWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLidPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
