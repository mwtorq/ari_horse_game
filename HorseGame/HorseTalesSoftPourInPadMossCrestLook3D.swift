import SceneKit
import UIKit

/// Soft HT SoftPourInPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPourInPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZQBlooms(on: root)
        addEZQStems(on: root)
        addEZQLeaves(on: root)
        addEZQBees(on: root)
        addEZQDew(on: root)
        addEZQGrass(on: root)
        addEZQButterfly(on: root)
        addEZQStone(on: root)
        addEZQSoil(on: root)
        addEZQCloth(on: root)
        addEZQBase(on: root)
        addEZQShadow(on: root)
        polishSoftPourInPadMossCrestMaterials(on: root)
    }

    private static func addEZQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPourInPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZQStems(on root: SCNNode) {
        if root.childNode(withName: "htEZQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPourInPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPourInPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZQBees(on root: SCNNode) {
        if root.childNode(withName: "htEZQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPourInPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZQDew(on root: SCNNode) {
        if root.childNode(withName: "htEZQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPourInPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPourInPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPourInPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZQStone(on root: SCNNode) {
        if root.childNode(withName: "htEZQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPourInPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPourInPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPourInPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZQBase(on root: SCNNode) {
        if root.childNode(withName: "htEZQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPourInPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPourInPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPourInPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
