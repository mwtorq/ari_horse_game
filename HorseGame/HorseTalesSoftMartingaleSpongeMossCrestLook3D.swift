import SceneKit
import UIKit

/// Soft HT SoftMartingaleSpongeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleSpongeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXYBlooms(on: root)
        addHXYStems(on: root)
        addHXYLeaves(on: root)
        addHXYBees(on: root)
        addHXYDew(on: root)
        addHXYGrass(on: root)
        addHXYButterfly(on: root)
        addHXYStone(on: root)
        addHXYSoil(on: root)
        addHXYCloth(on: root)
        addHXYBase(on: root)
        addHXYShadow(on: root)
        polishSoftMartingaleSpongeMossCrestMaterials(on: root)
    }

    private static func addHXYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleSpongeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXYStems(on root: SCNNode) {
        if root.childNode(withName: "htHXYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleSpongeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleSpongeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXYBees(on root: SCNNode) {
        if root.childNode(withName: "htHXYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleSpongeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXYDew(on root: SCNNode) {
        if root.childNode(withName: "htHXYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleSpongeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleSpongeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleSpongeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXYStone(on root: SCNNode) {
        if root.childNode(withName: "htHXYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleSpongeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMartingaleSpongeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMartingaleSpongeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXYBase(on root: SCNNode) {
        if root.childNode(withName: "htHXYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMartingaleSpongeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMartingaleSpongeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleSpongeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
