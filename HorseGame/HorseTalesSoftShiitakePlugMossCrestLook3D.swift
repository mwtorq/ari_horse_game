import SceneKit
import UIKit

/// Soft HT SoftShiitakePlugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShiitakePlugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPYBlooms(on: root)
        addDPYStems(on: root)
        addDPYLeaves(on: root)
        addDPYBees(on: root)
        addDPYDew(on: root)
        addDPYGrass(on: root)
        addDPYButterfly(on: root)
        addDPYStone(on: root)
        addDPYSoil(on: root)
        addDPYCloth(on: root)
        addDPYBase(on: root)
        addDPYShadow(on: root)
        polishSoftShiitakePlugMossCrestMaterials(on: root)
    }

    private static func addDPYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShiitakePlugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPYStems(on root: SCNNode) {
        if root.childNode(withName: "htDPYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShiitakePlugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShiitakePlugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPYBees(on root: SCNNode) {
        if root.childNode(withName: "htDPYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShiitakePlugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPYDew(on root: SCNNode) {
        if root.childNode(withName: "htDPYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShiitakePlugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShiitakePlugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShiitakePlugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPYStone(on root: SCNNode) {
        if root.childNode(withName: "htDPYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShiitakePlugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShiitakePlugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShiitakePlugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPYBase(on root: SCNNode) {
        if root.childNode(withName: "htDPYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShiitakePlugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShiitakePlugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShiitakePlugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
