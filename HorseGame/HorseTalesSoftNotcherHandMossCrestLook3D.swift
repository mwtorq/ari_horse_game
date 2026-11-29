import SceneKit
import UIKit

/// Soft HT SoftNotcherHandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNotcherHandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVYBlooms(on: root)
        addEVYStems(on: root)
        addEVYLeaves(on: root)
        addEVYBees(on: root)
        addEVYDew(on: root)
        addEVYGrass(on: root)
        addEVYButterfly(on: root)
        addEVYStone(on: root)
        addEVYSoil(on: root)
        addEVYCloth(on: root)
        addEVYBase(on: root)
        addEVYShadow(on: root)
        polishSoftNotcherHandMossCrestMaterials(on: root)
    }

    private static func addEVYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNotcherHandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVYStems(on root: SCNNode) {
        if root.childNode(withName: "htEVYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNotcherHandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNotcherHandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVYBees(on root: SCNNode) {
        if root.childNode(withName: "htEVYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNotcherHandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVYDew(on root: SCNNode) {
        if root.childNode(withName: "htEVYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNotcherHandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNotcherHandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNotcherHandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVYStone(on root: SCNNode) {
        if root.childNode(withName: "htEVYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNotcherHandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNotcherHandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNotcherHandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVYBase(on root: SCNNode) {
        if root.childNode(withName: "htEVYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNotcherHandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNotcherHandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNotcherHandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
