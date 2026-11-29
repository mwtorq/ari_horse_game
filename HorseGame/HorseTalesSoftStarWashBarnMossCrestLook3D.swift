import SceneKit
import UIKit

/// Soft HT SoftStarWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQQBlooms(on: root)
        addJQQStems(on: root)
        addJQQLeaves(on: root)
        addJQQBees(on: root)
        addJQQDew(on: root)
        addJQQGrass(on: root)
        addJQQButterfly(on: root)
        addJQQStone(on: root)
        addJQQSoil(on: root)
        addJQQCloth(on: root)
        addJQQBase(on: root)
        addJQQShadow(on: root)
        polishSoftStarWashBarnMossCrestMaterials(on: root)
    }

    private static func addJQQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQQStems(on root: SCNNode) {
        if root.childNode(withName: "htJQQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQQBees(on root: SCNNode) {
        if root.childNode(withName: "htJQQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQQDew(on root: SCNNode) {
        if root.childNode(withName: "htJQQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQQStone(on root: SCNNode) {
        if root.childNode(withName: "htJQQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQQBase(on root: SCNNode) {
        if root.childNode(withName: "htJQQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
