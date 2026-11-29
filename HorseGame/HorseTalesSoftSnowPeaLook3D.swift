import SceneKit
import UIKit

/// Soft HT SoftSnowPea accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnowPeaLook3D {

    static func applyAll(on root: SCNNode) {
        addSnwBlooms(on: root)
        addSnwStems(on: root)
        addSnwLeaves(on: root)
        addSnwBees(on: root)
        addSnwDew(on: root)
        addSnwGrass(on: root)
        addSnwButterfly(on: root)
        addSnwStone(on: root)
        addSnwSoil(on: root)
        addSnwCloth(on: root)
        addSnwBase(on: root)
        addSnwShadow(on: root)
        polishSoftSnowPeaMaterials(on: root)
    }

    private static func addSnwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSnwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnowPeaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnwStems(on root: SCNNode) {
        if root.childNode(withName: "htSnwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnowPeaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSnwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSnwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnowPeaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSnwBees(on root: SCNNode) {
        if root.childNode(withName: "htSnwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnowPeaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnwDew(on root: SCNNode) {
        if root.childNode(withName: "htSnwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnowPeaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSnwGrass(on root: SCNNode) {
        if root.childNode(withName: "htSnwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnowPeaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSnwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSnwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnowPeaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnwStone(on root: SCNNode) {
        if root.childNode(withName: "htSnwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnowPeaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSnwSoil(on root: SCNNode) {
        if root.childNode(withName: "htSnwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnowPeaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnwCloth(on root: SCNNode) {
        if root.childNode(withName: "htSnwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnowPeaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnwBase(on root: SCNNode) {
        if root.childNode(withName: "htSnwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnowPeaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnwShadow(on root: SCNNode) {
        if root.childNode(withName: "htSnwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnowPeaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnowPeaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
