import SceneKit
import UIKit

/// Soft HT SoftPumpkinRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPumpkinRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJQBlooms(on: root)
        addAJQStems(on: root)
        addAJQLeaves(on: root)
        addAJQBees(on: root)
        addAJQDew(on: root)
        addAJQGrass(on: root)
        addAJQButterfly(on: root)
        addAJQStone(on: root)
        addAJQSoil(on: root)
        addAJQCloth(on: root)
        addAJQBase(on: root)
        addAJQShadow(on: root)
        polishSoftPumpkinRowMossCrestMaterials(on: root)
    }

    private static func addAJQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPumpkinRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJQStems(on root: SCNNode) {
        if root.childNode(withName: "htAJQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPumpkinRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPumpkinRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJQBees(on root: SCNNode) {
        if root.childNode(withName: "htAJQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPumpkinRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJQDew(on root: SCNNode) {
        if root.childNode(withName: "htAJQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPumpkinRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJQGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPumpkinRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPumpkinRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJQStone(on root: SCNNode) {
        if root.childNode(withName: "htAJQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPumpkinRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJQSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPumpkinRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJQCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPumpkinRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJQBase(on root: SCNNode) {
        if root.childNode(withName: "htAJQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPumpkinRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJQShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPumpkinRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPumpkinRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
