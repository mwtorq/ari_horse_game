import SceneKit
import UIKit

/// Soft HT SoftCucumberTrellisMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCucumberTrellisMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPIBlooms(on: root)
        addAPIStems(on: root)
        addAPILeaves(on: root)
        addAPIBees(on: root)
        addAPIDew(on: root)
        addAPIGrass(on: root)
        addAPIButterfly(on: root)
        addAPIStone(on: root)
        addAPISoil(on: root)
        addAPICloth(on: root)
        addAPIBase(on: root)
        addAPIShadow(on: root)
        polishSoftCucumberTrellisMossCrestMaterials(on: root)
    }

    private static func addAPIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCucumberTrellisMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPIStems(on root: SCNNode) {
        if root.childNode(withName: "htAPIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCucumberTrellisMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPILeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCucumberTrellisMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPIBees(on root: SCNNode) {
        if root.childNode(withName: "htAPIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCucumberTrellisMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPIDew(on root: SCNNode) {
        if root.childNode(withName: "htAPIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCucumberTrellisMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPIGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCucumberTrellisMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCucumberTrellisMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPIStone(on root: SCNNode) {
        if root.childNode(withName: "htAPIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCucumberTrellisMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPISoil(on root: SCNNode) {
        if root.childNode(withName: "htAPISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCucumberTrellisMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPICloth(on root: SCNNode) {
        if root.childNode(withName: "htAPICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCucumberTrellisMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPIBase(on root: SCNNode) {
        if root.childNode(withName: "htAPIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCucumberTrellisMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPIShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCucumberTrellisMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCucumberTrellisMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
