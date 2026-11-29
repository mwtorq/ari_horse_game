import SceneKit
import UIKit

/// Soft HT SoftSnapPea accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnapPeaLook3D {

    static func applyAll(on root: SCNNode) {
        addSnqBlooms(on: root)
        addSnqStems(on: root)
        addSnqLeaves(on: root)
        addSnqBees(on: root)
        addSnqDew(on: root)
        addSnqGrass(on: root)
        addSnqButterfly(on: root)
        addSnqStone(on: root)
        addSnqSoil(on: root)
        addSnqCloth(on: root)
        addSnqBase(on: root)
        addSnqShadow(on: root)
        polishSoftSnapPeaMaterials(on: root)
    }

    private static func addSnqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSnqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnapPeaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnqStems(on root: SCNNode) {
        if root.childNode(withName: "htSnqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnapPeaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSnqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSnqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnapPeaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSnqBees(on root: SCNNode) {
        if root.childNode(withName: "htSnqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnapPeaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnqDew(on root: SCNNode) {
        if root.childNode(withName: "htSnqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnapPeaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSnqGrass(on root: SCNNode) {
        if root.childNode(withName: "htSnqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnapPeaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSnqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSnqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnapPeaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnqStone(on root: SCNNode) {
        if root.childNode(withName: "htSnqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnapPeaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSnqSoil(on root: SCNNode) {
        if root.childNode(withName: "htSnqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnapPeaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnqCloth(on root: SCNNode) {
        if root.childNode(withName: "htSnqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnapPeaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnqBase(on root: SCNNode) {
        if root.childNode(withName: "htSnqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnapPeaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnqShadow(on root: SCNNode) {
        if root.childNode(withName: "htSnqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnapPeaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnapPeaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
