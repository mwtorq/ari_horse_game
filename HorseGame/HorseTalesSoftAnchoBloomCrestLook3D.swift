import SceneKit
import UIKit

/// Soft HT SoftAnchoBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnchoBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQmmBlooms(on: root)
        addQmmStems(on: root)
        addQmmLeaves(on: root)
        addQmmBees(on: root)
        addQmmDew(on: root)
        addQmmGrass(on: root)
        addQmmButterfly(on: root)
        addQmmStone(on: root)
        addQmmSoil(on: root)
        addQmmCloth(on: root)
        addQmmBase(on: root)
        addQmmShadow(on: root)
        polishSoftAnchoBloomCrestMaterials(on: root)
    }

    private static func addQmmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQmmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnchoBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQmmStems(on root: SCNNode) {
        if root.childNode(withName: "htQmmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnchoBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQmmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQmmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnchoBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQmmBees(on root: SCNNode) {
        if root.childNode(withName: "htQmmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnchoBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQmmDew(on root: SCNNode) {
        if root.childNode(withName: "htQmmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnchoBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQmmGrass(on root: SCNNode) {
        if root.childNode(withName: "htQmmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnchoBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQmmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQmmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnchoBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQmmStone(on root: SCNNode) {
        if root.childNode(withName: "htQmmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnchoBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQmmSoil(on root: SCNNode) {
        if root.childNode(withName: "htQmmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnchoBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQmmCloth(on root: SCNNode) {
        if root.childNode(withName: "htQmmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnchoBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQmmBase(on root: SCNNode) {
        if root.childNode(withName: "htQmmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnchoBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQmmShadow(on root: SCNNode) {
        if root.childNode(withName: "htQmmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnchoBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnchoBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
