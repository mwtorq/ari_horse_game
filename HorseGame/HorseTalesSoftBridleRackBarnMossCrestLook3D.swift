import SceneKit
import UIKit

/// Soft HT SoftBridleRackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleRackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQWBlooms(on: root)
        addFQWStems(on: root)
        addFQWLeaves(on: root)
        addFQWBees(on: root)
        addFQWDew(on: root)
        addFQWGrass(on: root)
        addFQWButterfly(on: root)
        addFQWStone(on: root)
        addFQWSoil(on: root)
        addFQWCloth(on: root)
        addFQWBase(on: root)
        addFQWShadow(on: root)
        polishSoftBridleRackBarnMossCrestMaterials(on: root)
    }

    private static func addFQWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleRackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQWStems(on root: SCNNode) {
        if root.childNode(withName: "htFQWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleRackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleRackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQWBees(on root: SCNNode) {
        if root.childNode(withName: "htFQWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleRackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQWDew(on root: SCNNode) {
        if root.childNode(withName: "htFQWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleRackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleRackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleRackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQWStone(on root: SCNNode) {
        if root.childNode(withName: "htFQWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleRackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleRackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleRackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQWBase(on root: SCNNode) {
        if root.childNode(withName: "htFQWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleRackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBridleRackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleRackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
