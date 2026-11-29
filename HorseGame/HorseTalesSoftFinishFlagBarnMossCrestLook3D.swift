import SceneKit
import UIKit

/// Soft HT SoftFinishFlagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFinishFlagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMNBlooms(on: root)
        addFMNStems(on: root)
        addFMNLeaves(on: root)
        addFMNBees(on: root)
        addFMNDew(on: root)
        addFMNGrass(on: root)
        addFMNButterfly(on: root)
        addFMNStone(on: root)
        addFMNSoil(on: root)
        addFMNCloth(on: root)
        addFMNBase(on: root)
        addFMNShadow(on: root)
        polishSoftFinishFlagBarnMossCrestMaterials(on: root)
    }

    private static func addFMNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFinishFlagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMNStems(on root: SCNNode) {
        if root.childNode(withName: "htFMNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFinishFlagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFinishFlagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMNBees(on root: SCNNode) {
        if root.childNode(withName: "htFMNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFinishFlagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMNDew(on root: SCNNode) {
        if root.childNode(withName: "htFMNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFinishFlagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFinishFlagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFinishFlagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMNStone(on root: SCNNode) {
        if root.childNode(withName: "htFMNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFinishFlagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFinishFlagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFinishFlagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMNBase(on root: SCNNode) {
        if root.childNode(withName: "htFMNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFinishFlagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFinishFlagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFinishFlagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
