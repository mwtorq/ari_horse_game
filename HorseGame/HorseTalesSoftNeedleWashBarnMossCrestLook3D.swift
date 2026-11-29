import SceneKit
import UIKit

/// Soft HT SoftNeedleWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCYBlooms(on: root)
        addKCYStems(on: root)
        addKCYLeaves(on: root)
        addKCYBees(on: root)
        addKCYDew(on: root)
        addKCYGrass(on: root)
        addKCYButterfly(on: root)
        addKCYStone(on: root)
        addKCYSoil(on: root)
        addKCYCloth(on: root)
        addKCYBase(on: root)
        addKCYShadow(on: root)
        polishSoftNeedleWashBarnMossCrestMaterials(on: root)
    }

    private static func addKCYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCYStems(on root: SCNNode) {
        if root.childNode(withName: "htKCYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCYBees(on root: SCNNode) {
        if root.childNode(withName: "htKCYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCYDew(on root: SCNNode) {
        if root.childNode(withName: "htKCYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCYGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCYStone(on root: SCNNode) {
        if root.childNode(withName: "htKCYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCYSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedleWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCYCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedleWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCYBase(on root: SCNNode) {
        if root.childNode(withName: "htKCYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedleWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCYShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNeedleWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
