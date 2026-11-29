import SceneKit
import UIKit

/// Soft HT SoftPlowShareMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlowShareMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCAEBlooms(on: root)
        addCAEStems(on: root)
        addCAELeaves(on: root)
        addCAEBees(on: root)
        addCAEDew(on: root)
        addCAEGrass(on: root)
        addCAEButterfly(on: root)
        addCAEStone(on: root)
        addCAESoil(on: root)
        addCAECloth(on: root)
        addCAEBase(on: root)
        addCAEShadow(on: root)
        polishSoftPlowShareMossCrestMaterials(on: root)
    }

    private static func addCAEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCAEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAEBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlowShareMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAEStems(on root: SCNNode) {
        if root.childNode(withName: "htCAEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAEStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlowShareMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCAELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAELeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlowShareMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCAEBees(on root: SCNNode) {
        if root.childNode(withName: "htCAEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAEBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlowShareMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAEDew(on root: SCNNode) {
        if root.childNode(withName: "htCAEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAEDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlowShareMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCAEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCAEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAEGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlowShareMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCAEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCAEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAEButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlowShareMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAEStone(on root: SCNNode) {
        if root.childNode(withName: "htCAEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAEStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlowShareMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAESoil(on root: SCNNode) {
        if root.childNode(withName: "htCAESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAESoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlowShareMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAECloth(on root: SCNNode) {
        if root.childNode(withName: "htCAECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAECloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlowShareMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAEBase(on root: SCNNode) {
        if root.childNode(withName: "htCAEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAEBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlowShareMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCAEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAEShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlowShareMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlowShareMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
