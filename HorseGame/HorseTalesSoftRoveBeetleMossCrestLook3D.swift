import SceneKit
import UIKit

/// Soft HT SoftRoveBeetleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoveBeetleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSbpBlooms(on: root)
        addSbpStems(on: root)
        addSbpLeaves(on: root)
        addSbpBees(on: root)
        addSbpDew(on: root)
        addSbpGrass(on: root)
        addSbpButterfly(on: root)
        addSbpStone(on: root)
        addSbpSoil(on: root)
        addSbpCloth(on: root)
        addSbpBase(on: root)
        addSbpShadow(on: root)
        polishSoftRoveBeetleMossCrestMaterials(on: root)
    }

    private static func addSbpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSbpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbpBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoveBeetleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbpStems(on root: SCNNode) {
        if root.childNode(withName: "htSbpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbpStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoveBeetleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSbpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbpLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoveBeetleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSbpBees(on root: SCNNode) {
        if root.childNode(withName: "htSbpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbpBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoveBeetleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbpDew(on root: SCNNode) {
        if root.childNode(withName: "htSbpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbpDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoveBeetleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSbpGrass(on root: SCNNode) {
        if root.childNode(withName: "htSbpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbpGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoveBeetleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSbpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSbpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbpButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoveBeetleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbpStone(on root: SCNNode) {
        if root.childNode(withName: "htSbpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbpStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoveBeetleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbpSoil(on root: SCNNode) {
        if root.childNode(withName: "htSbpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbpSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoveBeetleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbpCloth(on root: SCNNode) {
        if root.childNode(withName: "htSbpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbpCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoveBeetleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbpBase(on root: SCNNode) {
        if root.childNode(withName: "htSbpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbpBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoveBeetleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbpShadow(on root: SCNNode) {
        if root.childNode(withName: "htSbpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbpShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoveBeetleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoveBeetleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
