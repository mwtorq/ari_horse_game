import SceneKit
import UIKit

/// Soft HT SoftBridleTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOMBlooms(on: root)
        addHOMStems(on: root)
        addHOMLeaves(on: root)
        addHOMBees(on: root)
        addHOMDew(on: root)
        addHOMGrass(on: root)
        addHOMButterfly(on: root)
        addHOMStone(on: root)
        addHOMSoil(on: root)
        addHOMCloth(on: root)
        addHOMBase(on: root)
        addHOMShadow(on: root)
        polishSoftBridleTowelMossCrestMaterials(on: root)
    }

    private static func addHOMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOMStems(on root: SCNNode) {
        if root.childNode(withName: "htHOMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOMBees(on root: SCNNode) {
        if root.childNode(withName: "htHOMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOMDew(on root: SCNNode) {
        if root.childNode(withName: "htHOMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOMStone(on root: SCNNode) {
        if root.childNode(withName: "htHOMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHOMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHOMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOMBase(on root: SCNNode) {
        if root.childNode(withName: "htHOMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
