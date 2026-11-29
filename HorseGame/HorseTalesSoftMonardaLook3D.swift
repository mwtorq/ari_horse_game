import SceneKit
import UIKit

/// Soft HT SoftMonarda accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMonardaLook3D {

    static func applyAll(on root: SCNNode) {
        addMndBlooms(on: root)
        addMndStems(on: root)
        addMndLeaves(on: root)
        addMndBees(on: root)
        addMndDew(on: root)
        addMndGrass(on: root)
        addMndButterfly(on: root)
        addMndStone(on: root)
        addMndSoil(on: root)
        addMndCloth(on: root)
        addMndBase(on: root)
        addMndShadow(on: root)
        polishSoftMonardaMaterials(on: root)
    }

    private static func addMndBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMndBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMndBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMonardaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMndStems(on root: SCNNode) {
        if root.childNode(withName: "htMndStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMndStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMonardaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMndLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMndLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMndLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMonardaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMndBees(on root: SCNNode) {
        if root.childNode(withName: "htMndBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMndBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMonardaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMndDew(on root: SCNNode) {
        if root.childNode(withName: "htMndDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMndDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMonardaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMndGrass(on root: SCNNode) {
        if root.childNode(withName: "htMndGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMndGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMonardaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMndButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMndButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMndButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMonardaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMndStone(on root: SCNNode) {
        if root.childNode(withName: "htMndStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMndStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMonardaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMndSoil(on root: SCNNode) {
        if root.childNode(withName: "htMndSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMndSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMonardaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMndCloth(on root: SCNNode) {
        if root.childNode(withName: "htMndCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMndCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMonardaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMndBase(on root: SCNNode) {
        if root.childNode(withName: "htMndBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMndBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMonardaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMndShadow(on root: SCNNode) {
        if root.childNode(withName: "htMndShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMndShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMonardaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMonardaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
