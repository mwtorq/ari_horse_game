import SceneKit
import UIKit

/// Soft HT SoftAwardWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJAQBlooms(on: root)
        addJAQStems(on: root)
        addJAQLeaves(on: root)
        addJAQBees(on: root)
        addJAQDew(on: root)
        addJAQGrass(on: root)
        addJAQButterfly(on: root)
        addJAQStone(on: root)
        addJAQSoil(on: root)
        addJAQCloth(on: root)
        addJAQBase(on: root)
        addJAQShadow(on: root)
        polishSoftAwardWashBarnMossCrestMaterials(on: root)
    }

    private static func addJAQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJAQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAQStems(on root: SCNNode) {
        if root.childNode(withName: "htJAQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJAQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJAQBees(on root: SCNNode) {
        if root.childNode(withName: "htJAQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAQDew(on root: SCNNode) {
        if root.childNode(withName: "htJAQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJAQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJAQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJAQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJAQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAQStone(on root: SCNNode) {
        if root.childNode(withName: "htJAQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJAQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAwardWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJAQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAwardWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAQBase(on root: SCNNode) {
        if root.childNode(withName: "htJAQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAwardWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJAQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAwardWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
