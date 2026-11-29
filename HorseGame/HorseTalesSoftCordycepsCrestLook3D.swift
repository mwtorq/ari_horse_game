import SceneKit
import UIKit

/// Soft HT SoftCordycepsCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCordycepsCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCovBlooms(on: root)
        addCovStems(on: root)
        addCovLeaves(on: root)
        addCovBees(on: root)
        addCovDew(on: root)
        addCovGrass(on: root)
        addCovButterfly(on: root)
        addCovStone(on: root)
        addCovSoil(on: root)
        addCovCloth(on: root)
        addCovBase(on: root)
        addCovShadow(on: root)
        polishSoftCordycepsCrestMaterials(on: root)
    }

    private static func addCovBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCovBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCovBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCordycepsCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCovStems(on root: SCNNode) {
        if root.childNode(withName: "htCovStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCovStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCordycepsCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCovLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCovLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCovLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCordycepsCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCovBees(on root: SCNNode) {
        if root.childNode(withName: "htCovBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCovBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCordycepsCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCovDew(on root: SCNNode) {
        if root.childNode(withName: "htCovDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCovDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCordycepsCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCovGrass(on root: SCNNode) {
        if root.childNode(withName: "htCovGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCovGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCordycepsCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCovButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCovButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCovButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCordycepsCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCovStone(on root: SCNNode) {
        if root.childNode(withName: "htCovStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCovStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCordycepsCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCovSoil(on root: SCNNode) {
        if root.childNode(withName: "htCovSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCovSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCordycepsCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCovCloth(on root: SCNNode) {
        if root.childNode(withName: "htCovCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCovCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCordycepsCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCovBase(on root: SCNNode) {
        if root.childNode(withName: "htCovBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCovBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCordycepsCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCovShadow(on root: SCNNode) {
        if root.childNode(withName: "htCovShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCovShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCordycepsCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCordycepsCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
