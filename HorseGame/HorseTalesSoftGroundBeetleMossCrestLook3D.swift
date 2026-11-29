import SceneKit
import UIKit

/// Soft HT SoftGroundBeetleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroundBeetleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRbpBlooms(on: root)
        addRbpStems(on: root)
        addRbpLeaves(on: root)
        addRbpBees(on: root)
        addRbpDew(on: root)
        addRbpGrass(on: root)
        addRbpButterfly(on: root)
        addRbpStone(on: root)
        addRbpSoil(on: root)
        addRbpCloth(on: root)
        addRbpBase(on: root)
        addRbpShadow(on: root)
        polishSoftGroundBeetleMossCrestMaterials(on: root)
    }

    private static func addRbpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRbpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbpBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroundBeetleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRbpStems(on root: SCNNode) {
        if root.childNode(withName: "htRbpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbpStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroundBeetleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRbpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRbpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbpLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroundBeetleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRbpBees(on root: SCNNode) {
        if root.childNode(withName: "htRbpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbpBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroundBeetleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRbpDew(on root: SCNNode) {
        if root.childNode(withName: "htRbpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbpDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroundBeetleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRbpGrass(on root: SCNNode) {
        if root.childNode(withName: "htRbpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbpGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroundBeetleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRbpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRbpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbpButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroundBeetleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRbpStone(on root: SCNNode) {
        if root.childNode(withName: "htRbpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbpStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroundBeetleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRbpSoil(on root: SCNNode) {
        if root.childNode(withName: "htRbpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbpSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroundBeetleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRbpCloth(on root: SCNNode) {
        if root.childNode(withName: "htRbpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbpCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroundBeetleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRbpBase(on root: SCNNode) {
        if root.childNode(withName: "htRbpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbpBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroundBeetleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRbpShadow(on root: SCNNode) {
        if root.childNode(withName: "htRbpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbpShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroundBeetleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroundBeetleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
