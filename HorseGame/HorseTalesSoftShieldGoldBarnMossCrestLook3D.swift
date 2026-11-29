import SceneKit
import UIKit

/// Soft HT SoftShieldGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOQBlooms(on: root)
        addJOQStems(on: root)
        addJOQLeaves(on: root)
        addJOQBees(on: root)
        addJOQDew(on: root)
        addJOQGrass(on: root)
        addJOQButterfly(on: root)
        addJOQStone(on: root)
        addJOQSoil(on: root)
        addJOQCloth(on: root)
        addJOQBase(on: root)
        addJOQShadow(on: root)
        polishSoftShieldGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJOQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOQStems(on root: SCNNode) {
        if root.childNode(withName: "htJOQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOQBees(on root: SCNNode) {
        if root.childNode(withName: "htJOQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOQDew(on root: SCNNode) {
        if root.childNode(withName: "htJOQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOQStone(on root: SCNNode) {
        if root.childNode(withName: "htJOQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShieldGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShieldGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOQBase(on root: SCNNode) {
        if root.childNode(withName: "htJOQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShieldGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShieldGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
