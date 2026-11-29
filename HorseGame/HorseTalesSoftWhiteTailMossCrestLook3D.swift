import SceneKit
import UIKit

/// Soft HT SoftWhiteTailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhiteTailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVfpBlooms(on: root)
        addVfpStems(on: root)
        addVfpLeaves(on: root)
        addVfpBees(on: root)
        addVfpDew(on: root)
        addVfpGrass(on: root)
        addVfpButterfly(on: root)
        addVfpStone(on: root)
        addVfpSoil(on: root)
        addVfpCloth(on: root)
        addVfpBase(on: root)
        addVfpShadow(on: root)
        polishSoftWhiteTailMossCrestMaterials(on: root)
    }

    private static func addVfpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVfpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfpBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhiteTailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVfpStems(on root: SCNNode) {
        if root.childNode(withName: "htVfpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfpStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhiteTailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVfpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVfpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfpLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhiteTailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVfpBees(on root: SCNNode) {
        if root.childNode(withName: "htVfpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfpBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhiteTailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVfpDew(on root: SCNNode) {
        if root.childNode(withName: "htVfpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfpDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhiteTailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVfpGrass(on root: SCNNode) {
        if root.childNode(withName: "htVfpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfpGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhiteTailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVfpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVfpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfpButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhiteTailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVfpStone(on root: SCNNode) {
        if root.childNode(withName: "htVfpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfpStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhiteTailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVfpSoil(on root: SCNNode) {
        if root.childNode(withName: "htVfpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfpSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWhiteTailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVfpCloth(on root: SCNNode) {
        if root.childNode(withName: "htVfpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfpCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWhiteTailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVfpBase(on root: SCNNode) {
        if root.childNode(withName: "htVfpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfpBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWhiteTailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVfpShadow(on root: SCNNode) {
        if root.childNode(withName: "htVfpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVfpShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWhiteTailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhiteTailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
