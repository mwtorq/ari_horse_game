import SceneKit
import UIKit

/// Soft HT SoftCardinalFlowerBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCardinalFlowerBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addCrbBlooms(on: root)
        addCrbStems(on: root)
        addCrbLeaves(on: root)
        addCrbBees(on: root)
        addCrbDew(on: root)
        addCrbGrass(on: root)
        addCrbButterfly(on: root)
        addCrbStone(on: root)
        addCrbSoil(on: root)
        addCrbCloth(on: root)
        addCrbBase(on: root)
        addCrbShadow(on: root)
        polishSoftCardinalFlowerBloomMaterials(on: root)
    }

    private static func addCrbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCrbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCardinalFlowerBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrbStems(on root: SCNNode) {
        if root.childNode(withName: "htCrbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCardinalFlowerBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCrbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCardinalFlowerBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCrbBees(on root: SCNNode) {
        if root.childNode(withName: "htCrbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCardinalFlowerBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrbDew(on root: SCNNode) {
        if root.childNode(withName: "htCrbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCardinalFlowerBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCrbGrass(on root: SCNNode) {
        if root.childNode(withName: "htCrbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCardinalFlowerBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCrbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCrbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCardinalFlowerBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrbStone(on root: SCNNode) {
        if root.childNode(withName: "htCrbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCardinalFlowerBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrbSoil(on root: SCNNode) {
        if root.childNode(withName: "htCrbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalFlowerBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrbCloth(on root: SCNNode) {
        if root.childNode(withName: "htCrbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalFlowerBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrbBase(on root: SCNNode) {
        if root.childNode(withName: "htCrbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalFlowerBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrbShadow(on root: SCNNode) {
        if root.childNode(withName: "htCrbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCardinalFlowerBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCardinalFlowerBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
