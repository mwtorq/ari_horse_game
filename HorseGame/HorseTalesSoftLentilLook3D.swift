import SceneKit
import UIKit

/// Soft HT SoftLentil accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLentilLook3D {

    static func applyAll(on root: SCNNode) {
        addSlnBlooms(on: root)
        addSlnStems(on: root)
        addSlnLeaves(on: root)
        addSlnBees(on: root)
        addSlnDew(on: root)
        addSlnGrass(on: root)
        addSlnButterfly(on: root)
        addSlnStone(on: root)
        addSlnSoil(on: root)
        addSlnCloth(on: root)
        addSlnBase(on: root)
        addSlnShadow(on: root)
        polishSoftLentilMaterials(on: root)
    }

    private static func addSlnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSlnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLentilBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlnStems(on root: SCNNode) {
        if root.childNode(withName: "htSlnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLentilStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSlnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLentilLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSlnBees(on root: SCNNode) {
        if root.childNode(withName: "htSlnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLentilBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlnDew(on root: SCNNode) {
        if root.childNode(withName: "htSlnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLentilDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSlnGrass(on root: SCNNode) {
        if root.childNode(withName: "htSlnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLentilGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSlnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSlnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLentilButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlnStone(on root: SCNNode) {
        if root.childNode(withName: "htSlnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLentilStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlnSoil(on root: SCNNode) {
        if root.childNode(withName: "htSlnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLentilSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlnCloth(on root: SCNNode) {
        if root.childNode(withName: "htSlnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLentilCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlnBase(on root: SCNNode) {
        if root.childNode(withName: "htSlnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLentilBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlnShadow(on root: SCNNode) {
        if root.childNode(withName: "htSlnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLentilShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLentilMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
