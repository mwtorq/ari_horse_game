import SceneKit
import UIKit

/// Soft HT SoftLabSinkBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLabSinkBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFQBlooms(on: root)
        addGFQStems(on: root)
        addGFQLeaves(on: root)
        addGFQBees(on: root)
        addGFQDew(on: root)
        addGFQGrass(on: root)
        addGFQButterfly(on: root)
        addGFQStone(on: root)
        addGFQSoil(on: root)
        addGFQCloth(on: root)
        addGFQBase(on: root)
        addGFQShadow(on: root)
        polishSoftLabSinkBarnMossCrestMaterials(on: root)
    }

    private static func addGFQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLabSinkBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFQStems(on root: SCNNode) {
        if root.childNode(withName: "htGFQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLabSinkBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLabSinkBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFQBees(on root: SCNNode) {
        if root.childNode(withName: "htGFQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLabSinkBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFQDew(on root: SCNNode) {
        if root.childNode(withName: "htGFQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLabSinkBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLabSinkBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLabSinkBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFQStone(on root: SCNNode) {
        if root.childNode(withName: "htGFQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLabSinkBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLabSinkBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLabSinkBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFQBase(on root: SCNNode) {
        if root.childNode(withName: "htGFQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLabSinkBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLabSinkBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLabSinkBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
