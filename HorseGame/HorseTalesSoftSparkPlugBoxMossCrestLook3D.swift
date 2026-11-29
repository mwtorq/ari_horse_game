import SceneKit
import UIKit

/// Soft HT SoftSparkPlugBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSparkPlugBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECEBlooms(on: root)
        addECEStems(on: root)
        addECELeaves(on: root)
        addECEBees(on: root)
        addECEDew(on: root)
        addECEGrass(on: root)
        addECEButterfly(on: root)
        addECEStone(on: root)
        addECESoil(on: root)
        addECECloth(on: root)
        addECEBase(on: root)
        addECEShadow(on: root)
        polishSoftSparkPlugBoxMossCrestMaterials(on: root)
    }

    private static func addECEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSparkPlugBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECEStems(on root: SCNNode) {
        if root.childNode(withName: "htECEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSparkPlugBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECELeaves(on root: SCNNode) {
        if root.childNode(withName: "htECELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSparkPlugBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECEBees(on root: SCNNode) {
        if root.childNode(withName: "htECEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSparkPlugBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECEDew(on root: SCNNode) {
        if root.childNode(withName: "htECEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSparkPlugBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECEGrass(on root: SCNNode) {
        if root.childNode(withName: "htECEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSparkPlugBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSparkPlugBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECEStone(on root: SCNNode) {
        if root.childNode(withName: "htECEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSparkPlugBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECESoil(on root: SCNNode) {
        if root.childNode(withName: "htECESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSparkPlugBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECECloth(on root: SCNNode) {
        if root.childNode(withName: "htECECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSparkPlugBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECEBase(on root: SCNNode) {
        if root.childNode(withName: "htECEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSparkPlugBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECEShadow(on root: SCNNode) {
        if root.childNode(withName: "htECEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSparkPlugBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSparkPlugBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
