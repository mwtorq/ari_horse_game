import SceneKit
import UIKit

/// Soft HT SoftFenceClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVQBlooms(on: root)
        addGVQStems(on: root)
        addGVQLeaves(on: root)
        addGVQBees(on: root)
        addGVQDew(on: root)
        addGVQGrass(on: root)
        addGVQButterfly(on: root)
        addGVQStone(on: root)
        addGVQSoil(on: root)
        addGVQCloth(on: root)
        addGVQBase(on: root)
        addGVQShadow(on: root)
        polishSoftFenceClipBarnMossCrestMaterials(on: root)
    }

    private static func addGVQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVQStems(on root: SCNNode) {
        if root.childNode(withName: "htGVQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVQBees(on root: SCNNode) {
        if root.childNode(withName: "htGVQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVQDew(on root: SCNNode) {
        if root.childNode(withName: "htGVQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVQStone(on root: SCNNode) {
        if root.childNode(withName: "htGVQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenceClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenceClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVQBase(on root: SCNNode) {
        if root.childNode(withName: "htGVQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenceClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenceClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
