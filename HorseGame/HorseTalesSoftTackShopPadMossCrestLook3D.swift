import SceneKit
import UIKit

/// Soft HT SoftTackShopPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHAOBlooms(on: root)
        addHAOStems(on: root)
        addHAOLeaves(on: root)
        addHAOBees(on: root)
        addHAODew(on: root)
        addHAOGrass(on: root)
        addHAOButterfly(on: root)
        addHAOStone(on: root)
        addHAOSoil(on: root)
        addHAOCloth(on: root)
        addHAOBase(on: root)
        addHAOShadow(on: root)
        polishSoftTackShopPadMossCrestMaterials(on: root)
    }

    private static func addHAOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHAOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAOStems(on root: SCNNode) {
        if root.childNode(withName: "htHAOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHAOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHAOBees(on root: SCNNode) {
        if root.childNode(withName: "htHAOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAODew(on root: SCNNode) {
        if root.childNode(withName: "htHAODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHAOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHAOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHAOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHAOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAOStone(on root: SCNNode) {
        if root.childNode(withName: "htHAOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHAOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackShopPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHAOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackShopPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAOBase(on root: SCNNode) {
        if root.childNode(withName: "htHAOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackShopPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHAOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackShopPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
