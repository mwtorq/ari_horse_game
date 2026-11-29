import SceneKit
import UIKit

/// Soft HT SoftKneelingPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKneelingPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTNBlooms(on: root)
        addDTNStems(on: root)
        addDTNLeaves(on: root)
        addDTNBees(on: root)
        addDTNDew(on: root)
        addDTNGrass(on: root)
        addDTNButterfly(on: root)
        addDTNStone(on: root)
        addDTNSoil(on: root)
        addDTNCloth(on: root)
        addDTNBase(on: root)
        addDTNShadow(on: root)
        polishSoftKneelingPadMossCrestMaterials(on: root)
    }

    private static func addDTNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softKneelingPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTNStems(on root: SCNNode) {
        if root.childNode(withName: "htDTNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softKneelingPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softKneelingPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTNBees(on root: SCNNode) {
        if root.childNode(withName: "htDTNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softKneelingPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTNDew(on root: SCNNode) {
        if root.childNode(withName: "htDTNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softKneelingPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softKneelingPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softKneelingPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTNStone(on root: SCNNode) {
        if root.childNode(withName: "htDTNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softKneelingPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKneelingPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKneelingPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTNBase(on root: SCNNode) {
        if root.childNode(withName: "htDTNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKneelingPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softKneelingPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKneelingPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
