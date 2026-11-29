import SceneKit
import UIKit

/// Soft HT SoftCornSilk accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCornSilkLook3D {

    static func applyAll(on root: SCNNode) {
        addCskBlooms(on: root)
        addCskStems(on: root)
        addCskLeaves(on: root)
        addCskBees(on: root)
        addCskDew(on: root)
        addCskGrass(on: root)
        addCskButterfly(on: root)
        addCskStone(on: root)
        addCskSoil(on: root)
        addCskCloth(on: root)
        addCskBase(on: root)
        addCskShadow(on: root)
        polishSoftCornSilkMaterials(on: root)
    }

    private static func addCskBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCskBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCskBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCornSilkBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCskStems(on root: SCNNode) {
        if root.childNode(withName: "htCskStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCskStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCornSilkStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCskLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCskLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCskLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCornSilkLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCskBees(on root: SCNNode) {
        if root.childNode(withName: "htCskBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCskBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCornSilkBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCskDew(on root: SCNNode) {
        if root.childNode(withName: "htCskDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCskDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCornSilkDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCskGrass(on root: SCNNode) {
        if root.childNode(withName: "htCskGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCskGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCornSilkGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCskButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCskButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCskButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCornSilkButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCskStone(on root: SCNNode) {
        if root.childNode(withName: "htCskStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCskStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCornSilkStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCskSoil(on root: SCNNode) {
        if root.childNode(withName: "htCskSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCskSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCornSilkSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCskCloth(on root: SCNNode) {
        if root.childNode(withName: "htCskCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCskCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCornSilkCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCskBase(on root: SCNNode) {
        if root.childNode(withName: "htCskBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCskBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCornSilkBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCskShadow(on root: SCNNode) {
        if root.childNode(withName: "htCskShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCskShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCornSilkShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCornSilkMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
