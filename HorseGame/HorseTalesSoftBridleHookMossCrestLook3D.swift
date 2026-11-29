import SceneKit
import UIKit

/// Soft HT SoftBridleHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAquBlooms(on: root)
        addAquStems(on: root)
        addAquLeaves(on: root)
        addAquBees(on: root)
        addAquDew(on: root)
        addAquGrass(on: root)
        addAquButterfly(on: root)
        addAquStone(on: root)
        addAquSoil(on: root)
        addAquCloth(on: root)
        addAquBase(on: root)
        addAquShadow(on: root)
        polishSoftBridleHookMossCrestMaterials(on: root)
    }

    private static func addAquBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAquBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAquBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAquStems(on root: SCNNode) {
        if root.childNode(withName: "htAquStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAquStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAquLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAquLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAquLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAquBees(on root: SCNNode) {
        if root.childNode(withName: "htAquBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAquBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAquDew(on root: SCNNode) {
        if root.childNode(withName: "htAquDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAquDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAquGrass(on root: SCNNode) {
        if root.childNode(withName: "htAquGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAquGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAquButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAquButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAquButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAquStone(on root: SCNNode) {
        if root.childNode(withName: "htAquStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAquStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAquSoil(on root: SCNNode) {
        if root.childNode(withName: "htAquSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAquSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAquCloth(on root: SCNNode) {
        if root.childNode(withName: "htAquCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAquCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAquBase(on root: SCNNode) {
        if root.childNode(withName: "htAquBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAquBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAquShadow(on root: SCNNode) {
        if root.childNode(withName: "htAquShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAquShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
