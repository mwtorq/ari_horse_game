import SceneKit
import UIKit

/// Soft HT SoftScrollPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJQBlooms(on: root)
        addJJQStems(on: root)
        addJJQLeaves(on: root)
        addJJQBees(on: root)
        addJJQDew(on: root)
        addJJQGrass(on: root)
        addJJQButterfly(on: root)
        addJJQStone(on: root)
        addJJQSoil(on: root)
        addJJQCloth(on: root)
        addJJQBase(on: root)
        addJJQShadow(on: root)
        polishSoftScrollPinBarnMossCrestMaterials(on: root)
    }

    private static func addJJQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJQStems(on root: SCNNode) {
        if root.childNode(withName: "htJJQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJQBees(on root: SCNNode) {
        if root.childNode(withName: "htJJQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJQDew(on root: SCNNode) {
        if root.childNode(withName: "htJJQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJQStone(on root: SCNNode) {
        if root.childNode(withName: "htJJQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrollPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrollPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJQBase(on root: SCNNode) {
        if root.childNode(withName: "htJJQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrollPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrollPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
