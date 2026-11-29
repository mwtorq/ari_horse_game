import SceneKit
import UIKit

/// Soft HT SoftEchinacea accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEchinaceaLook3D {

    static func applyAll(on root: SCNNode) {
        addEchBlooms(on: root)
        addEchStems(on: root)
        addEchLeaves(on: root)
        addEchBees(on: root)
        addEchDew(on: root)
        addEchGrass(on: root)
        addEchButterfly(on: root)
        addEchStone(on: root)
        addEchSoil(on: root)
        addEchCloth(on: root)
        addEchBase(on: root)
        addEchShadow(on: root)
        polishSoftEchinaceaMaterials(on: root)
    }

    private static func addEchBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEchBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEchBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEchinaceaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEchStems(on root: SCNNode) {
        if root.childNode(withName: "htEchStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEchStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEchinaceaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEchLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEchLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEchLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEchinaceaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEchBees(on root: SCNNode) {
        if root.childNode(withName: "htEchBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEchBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEchinaceaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEchDew(on root: SCNNode) {
        if root.childNode(withName: "htEchDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEchDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEchinaceaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEchGrass(on root: SCNNode) {
        if root.childNode(withName: "htEchGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEchGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEchinaceaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEchButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEchButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEchButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEchinaceaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEchStone(on root: SCNNode) {
        if root.childNode(withName: "htEchStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEchStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEchinaceaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEchSoil(on root: SCNNode) {
        if root.childNode(withName: "htEchSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEchSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEchinaceaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEchCloth(on root: SCNNode) {
        if root.childNode(withName: "htEchCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEchCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEchinaceaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEchBase(on root: SCNNode) {
        if root.childNode(withName: "htEchBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEchBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEchinaceaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEchShadow(on root: SCNNode) {
        if root.childNode(withName: "htEchShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEchShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEchinaceaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEchinaceaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
