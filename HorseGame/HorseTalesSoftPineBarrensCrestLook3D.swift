import SceneKit
import UIKit

/// Soft HT SoftPineBarrensCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPineBarrensCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPbrBlooms(on: root)
        addPbrStems(on: root)
        addPbrLeaves(on: root)
        addPbrBees(on: root)
        addPbrDew(on: root)
        addPbrGrass(on: root)
        addPbrButterfly(on: root)
        addPbrStone(on: root)
        addPbrSoil(on: root)
        addPbrCloth(on: root)
        addPbrBase(on: root)
        addPbrShadow(on: root)
        polishSoftPineBarrensCrestMaterials(on: root)
    }

    private static func addPbrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPbrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPineBarrensCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbrStems(on root: SCNNode) {
        if root.childNode(withName: "htPbrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPineBarrensCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPbrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPbrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPineBarrensCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPbrBees(on root: SCNNode) {
        if root.childNode(withName: "htPbrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPineBarrensCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbrDew(on root: SCNNode) {
        if root.childNode(withName: "htPbrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPineBarrensCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPbrGrass(on root: SCNNode) {
        if root.childNode(withName: "htPbrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPineBarrensCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPbrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPbrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPineBarrensCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbrStone(on root: SCNNode) {
        if root.childNode(withName: "htPbrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPineBarrensCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPbrSoil(on root: SCNNode) {
        if root.childNode(withName: "htPbrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPineBarrensCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbrCloth(on root: SCNNode) {
        if root.childNode(withName: "htPbrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPineBarrensCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbrBase(on root: SCNNode) {
        if root.childNode(withName: "htPbrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPineBarrensCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbrShadow(on root: SCNNode) {
        if root.childNode(withName: "htPbrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPineBarrensCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPineBarrensCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
