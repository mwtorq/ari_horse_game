import SceneKit
import UIKit

/// Soft HT SoftIrisBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIrisBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDmlBlooms(on: root)
        addDmlStems(on: root)
        addDmlLeaves(on: root)
        addDmlBees(on: root)
        addDmlDew(on: root)
        addDmlGrass(on: root)
        addDmlButterfly(on: root)
        addDmlStone(on: root)
        addDmlSoil(on: root)
        addDmlCloth(on: root)
        addDmlBase(on: root)
        addDmlShadow(on: root)
        polishSoftIrisBedMossCrestMaterials(on: root)
    }

    private static func addDmlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDmlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softIrisBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmlStems(on root: SCNNode) {
        if root.childNode(withName: "htDmlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softIrisBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDmlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDmlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softIrisBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDmlBees(on root: SCNNode) {
        if root.childNode(withName: "htDmlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softIrisBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmlDew(on root: SCNNode) {
        if root.childNode(withName: "htDmlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softIrisBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDmlGrass(on root: SCNNode) {
        if root.childNode(withName: "htDmlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softIrisBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDmlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDmlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softIrisBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmlStone(on root: SCNNode) {
        if root.childNode(withName: "htDmlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softIrisBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDmlSoil(on root: SCNNode) {
        if root.childNode(withName: "htDmlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIrisBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmlCloth(on root: SCNNode) {
        if root.childNode(withName: "htDmlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIrisBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmlBase(on root: SCNNode) {
        if root.childNode(withName: "htDmlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIrisBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmlShadow(on root: SCNNode) {
        if root.childNode(withName: "htDmlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIrisBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIrisBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
