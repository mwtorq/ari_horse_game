import SceneKit
import UIKit

/// Soft HT SoftHuntBridleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHuntBridleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIQBlooms(on: root)
        addFIQStems(on: root)
        addFIQLeaves(on: root)
        addFIQBees(on: root)
        addFIQDew(on: root)
        addFIQGrass(on: root)
        addFIQButterfly(on: root)
        addFIQStone(on: root)
        addFIQSoil(on: root)
        addFIQCloth(on: root)
        addFIQBase(on: root)
        addFIQShadow(on: root)
        polishSoftHuntBridleBarnMossCrestMaterials(on: root)
    }

    private static func addFIQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHuntBridleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIQStems(on root: SCNNode) {
        if root.childNode(withName: "htFIQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHuntBridleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHuntBridleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIQBees(on root: SCNNode) {
        if root.childNode(withName: "htFIQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHuntBridleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIQDew(on root: SCNNode) {
        if root.childNode(withName: "htFIQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHuntBridleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHuntBridleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHuntBridleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIQStone(on root: SCNNode) {
        if root.childNode(withName: "htFIQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHuntBridleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFIQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHuntBridleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFIQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHuntBridleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIQBase(on root: SCNNode) {
        if root.childNode(withName: "htFIQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHuntBridleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHuntBridleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHuntBridleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
