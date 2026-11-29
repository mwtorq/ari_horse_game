import SceneKit
import UIKit

/// Soft HT SoftSucculentBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSucculentBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQMBlooms(on: root)
        addAQMStems(on: root)
        addAQMLeaves(on: root)
        addAQMBees(on: root)
        addAQMDew(on: root)
        addAQMGrass(on: root)
        addAQMButterfly(on: root)
        addAQMStone(on: root)
        addAQMSoil(on: root)
        addAQMCloth(on: root)
        addAQMBase(on: root)
        addAQMShadow(on: root)
        polishSoftSucculentBedMossCrestMaterials(on: root)
    }

    private static func addAQMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQMBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSucculentBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQMStems(on root: SCNNode) {
        if root.childNode(withName: "htAQMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQMStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSucculentBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQMLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSucculentBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQMBees(on root: SCNNode) {
        if root.childNode(withName: "htAQMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQMBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSucculentBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQMDew(on root: SCNNode) {
        if root.childNode(withName: "htAQMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQMDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSucculentBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQMGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQMGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSucculentBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQMButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSucculentBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQMStone(on root: SCNNode) {
        if root.childNode(withName: "htAQMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQMStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSucculentBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQMSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQMSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSucculentBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQMCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQMCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSucculentBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQMBase(on root: SCNNode) {
        if root.childNode(withName: "htAQMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQMBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSucculentBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQMShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQMShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSucculentBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSucculentBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
