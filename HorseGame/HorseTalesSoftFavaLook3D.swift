import SceneKit
import UIKit

/// Soft HT SoftFava accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFavaLook3D {

    static func applyAll(on root: SCNNode) {
        addSfvBlooms(on: root)
        addSfvStems(on: root)
        addSfvLeaves(on: root)
        addSfvBees(on: root)
        addSfvDew(on: root)
        addSfvGrass(on: root)
        addSfvButterfly(on: root)
        addSfvStone(on: root)
        addSfvSoil(on: root)
        addSfvCloth(on: root)
        addSfvBase(on: root)
        addSfvShadow(on: root)
        polishSoftFavaMaterials(on: root)
    }

    private static func addSfvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSfvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfvBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFavaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfvStems(on root: SCNNode) {
        if root.childNode(withName: "htSfvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfvStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFavaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSfvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfvLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFavaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSfvBees(on root: SCNNode) {
        if root.childNode(withName: "htSfvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfvBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFavaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfvDew(on root: SCNNode) {
        if root.childNode(withName: "htSfvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfvDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFavaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSfvGrass(on root: SCNNode) {
        if root.childNode(withName: "htSfvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfvGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFavaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSfvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSfvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfvButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFavaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSfvStone(on root: SCNNode) {
        if root.childNode(withName: "htSfvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfvStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFavaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSfvSoil(on root: SCNNode) {
        if root.childNode(withName: "htSfvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfvSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFavaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfvCloth(on root: SCNNode) {
        if root.childNode(withName: "htSfvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfvCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFavaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfvBase(on root: SCNNode) {
        if root.childNode(withName: "htSfvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfvBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFavaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSfvShadow(on root: SCNNode) {
        if root.childNode(withName: "htSfvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSfvShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFavaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFavaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
