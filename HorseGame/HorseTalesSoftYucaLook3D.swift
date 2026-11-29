import SceneKit
import UIKit

/// Soft HT SoftYuca accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYucaLook3D {

    static func applyAll(on root: SCNNode) {
        addYucBlooms(on: root)
        addYucStems(on: root)
        addYucLeaves(on: root)
        addYucBees(on: root)
        addYucDew(on: root)
        addYucGrass(on: root)
        addYucButterfly(on: root)
        addYucStone(on: root)
        addYucSoil(on: root)
        addYucCloth(on: root)
        addYucBase(on: root)
        addYucShadow(on: root)
        polishSoftYucaMaterials(on: root)
    }

    private static func addYucBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYucBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYucBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softYucaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYucStems(on root: SCNNode) {
        if root.childNode(withName: "htYucStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYucStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softYucaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYucLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYucLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYucLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softYucaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYucBees(on root: SCNNode) {
        if root.childNode(withName: "htYucBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYucBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softYucaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYucDew(on root: SCNNode) {
        if root.childNode(withName: "htYucDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYucDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softYucaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYucGrass(on root: SCNNode) {
        if root.childNode(withName: "htYucGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYucGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softYucaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYucButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYucButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYucButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softYucaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYucStone(on root: SCNNode) {
        if root.childNode(withName: "htYucStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYucStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softYucaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYucSoil(on root: SCNNode) {
        if root.childNode(withName: "htYucSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYucSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYucaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYucCloth(on root: SCNNode) {
        if root.childNode(withName: "htYucCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYucCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYucaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYucBase(on root: SCNNode) {
        if root.childNode(withName: "htYucBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYucBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYucaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYucShadow(on root: SCNNode) {
        if root.childNode(withName: "htYucShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYucShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYucaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYucaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
