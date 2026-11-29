import SceneKit
import UIKit

/// Soft HT SoftNightLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNightLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEAQBlooms(on: root)
        addEAQStems(on: root)
        addEAQLeaves(on: root)
        addEAQBees(on: root)
        addEAQDew(on: root)
        addEAQGrass(on: root)
        addEAQButterfly(on: root)
        addEAQStone(on: root)
        addEAQSoil(on: root)
        addEAQCloth(on: root)
        addEAQBase(on: root)
        addEAQShadow(on: root)
        polishSoftNightLightMossCrestMaterials(on: root)
    }

    private static func addEAQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEAQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNightLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAQStems(on root: SCNNode) {
        if root.childNode(withName: "htEAQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNightLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEAQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNightLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEAQBees(on root: SCNNode) {
        if root.childNode(withName: "htEAQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNightLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAQDew(on root: SCNNode) {
        if root.childNode(withName: "htEAQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNightLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEAQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEAQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNightLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEAQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEAQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNightLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAQStone(on root: SCNNode) {
        if root.childNode(withName: "htEAQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNightLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEAQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNightLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEAQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNightLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAQBase(on root: SCNNode) {
        if root.childNode(withName: "htEAQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNightLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEAQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNightLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNightLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
