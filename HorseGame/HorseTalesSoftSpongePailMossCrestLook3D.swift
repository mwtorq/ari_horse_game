import SceneKit
import UIKit

/// Soft HT SoftSpongePailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpongePailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATYBlooms(on: root)
        addATYStems(on: root)
        addATYLeaves(on: root)
        addATYBees(on: root)
        addATYDew(on: root)
        addATYGrass(on: root)
        addATYButterfly(on: root)
        addATYStone(on: root)
        addATYSoil(on: root)
        addATYCloth(on: root)
        addATYBase(on: root)
        addATYShadow(on: root)
        polishSoftSpongePailMossCrestMaterials(on: root)
    }

    private static func addATYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpongePailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATYStems(on root: SCNNode) {
        if root.childNode(withName: "htATYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpongePailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpongePailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATYBees(on root: SCNNode) {
        if root.childNode(withName: "htATYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpongePailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATYDew(on root: SCNNode) {
        if root.childNode(withName: "htATYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpongePailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATYGrass(on root: SCNNode) {
        if root.childNode(withName: "htATYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpongePailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpongePailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATYStone(on root: SCNNode) {
        if root.childNode(withName: "htATYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpongePailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATYSoil(on root: SCNNode) {
        if root.childNode(withName: "htATYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpongePailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATYCloth(on root: SCNNode) {
        if root.childNode(withName: "htATYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpongePailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATYBase(on root: SCNNode) {
        if root.childNode(withName: "htATYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpongePailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATYShadow(on root: SCNNode) {
        if root.childNode(withName: "htATYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpongePailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpongePailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
