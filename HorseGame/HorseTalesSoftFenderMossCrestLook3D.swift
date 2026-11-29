import SceneKit
import UIKit

/// Soft HT SoftFenderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXYBlooms(on: root)
        addAXYStems(on: root)
        addAXYLeaves(on: root)
        addAXYBees(on: root)
        addAXYDew(on: root)
        addAXYGrass(on: root)
        addAXYButterfly(on: root)
        addAXYStone(on: root)
        addAXYSoil(on: root)
        addAXYCloth(on: root)
        addAXYBase(on: root)
        addAXYShadow(on: root)
        polishSoftFenderMossCrestMaterials(on: root)
    }

    private static func addAXYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXYStems(on root: SCNNode) {
        if root.childNode(withName: "htAXYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXYBees(on root: SCNNode) {
        if root.childNode(withName: "htAXYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXYDew(on root: SCNNode) {
        if root.childNode(withName: "htAXYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXYGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXYStone(on root: SCNNode) {
        if root.childNode(withName: "htAXYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXYSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXYCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXYBase(on root: SCNNode) {
        if root.childNode(withName: "htAXYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXYShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFenderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
