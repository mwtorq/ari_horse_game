import SceneKit
import UIKit

/// Soft HT SoftBridleTreeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleTreeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOWBlooms(on: root)
        addHOWStems(on: root)
        addHOWLeaves(on: root)
        addHOWBees(on: root)
        addHOWDew(on: root)
        addHOWGrass(on: root)
        addHOWButterfly(on: root)
        addHOWStone(on: root)
        addHOWSoil(on: root)
        addHOWCloth(on: root)
        addHOWBase(on: root)
        addHOWShadow(on: root)
        polishSoftBridleTreeMossCrestMaterials(on: root)
    }

    private static func addHOWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleTreeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOWStems(on root: SCNNode) {
        if root.childNode(withName: "htHOWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleTreeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleTreeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOWBees(on root: SCNNode) {
        if root.childNode(withName: "htHOWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleTreeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOWDew(on root: SCNNode) {
        if root.childNode(withName: "htHOWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleTreeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleTreeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleTreeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOWStone(on root: SCNNode) {
        if root.childNode(withName: "htHOWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleTreeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHOWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleTreeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHOWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleTreeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOWBase(on root: SCNNode) {
        if root.childNode(withName: "htHOWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleTreeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleTreeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleTreeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
