import SceneKit
import UIKit

/// Soft HT SoftBladeWashShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBladeWashShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTNBlooms(on: root)
        addFTNStems(on: root)
        addFTNLeaves(on: root)
        addFTNBees(on: root)
        addFTNDew(on: root)
        addFTNGrass(on: root)
        addFTNButterfly(on: root)
        addFTNStone(on: root)
        addFTNSoil(on: root)
        addFTNCloth(on: root)
        addFTNBase(on: root)
        addFTNShadow(on: root)
        polishSoftBladeWashShowMossCrestMaterials(on: root)
    }

    private static func addFTNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBladeWashShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTNStems(on root: SCNNode) {
        if root.childNode(withName: "htFTNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBladeWashShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBladeWashShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTNBees(on root: SCNNode) {
        if root.childNode(withName: "htFTNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBladeWashShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTNDew(on root: SCNNode) {
        if root.childNode(withName: "htFTNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBladeWashShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBladeWashShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBladeWashShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTNStone(on root: SCNNode) {
        if root.childNode(withName: "htFTNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBladeWashShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBladeWashShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBladeWashShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTNBase(on root: SCNNode) {
        if root.childNode(withName: "htFTNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBladeWashShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBladeWashShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBladeWashShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
