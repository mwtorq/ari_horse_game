import SceneKit
import UIKit

/// Soft HT SoftAvocadoRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAvocadoRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMPBlooms(on: root)
        addAMPStems(on: root)
        addAMPLeaves(on: root)
        addAMPBees(on: root)
        addAMPDew(on: root)
        addAMPGrass(on: root)
        addAMPButterfly(on: root)
        addAMPStone(on: root)
        addAMPSoil(on: root)
        addAMPCloth(on: root)
        addAMPBase(on: root)
        addAMPShadow(on: root)
        polishSoftAvocadoRowMossCrestMaterials(on: root)
    }

    private static func addAMPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softAvocadoRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMPStems(on root: SCNNode) {
        if root.childNode(withName: "htAMPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softAvocadoRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softAvocadoRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMPBees(on root: SCNNode) {
        if root.childNode(withName: "htAMPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softAvocadoRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMPDew(on root: SCNNode) {
        if root.childNode(withName: "htAMPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softAvocadoRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMPGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softAvocadoRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softAvocadoRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMPStone(on root: SCNNode) {
        if root.childNode(withName: "htAMPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softAvocadoRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMPSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAvocadoRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMPCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAvocadoRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMPBase(on root: SCNNode) {
        if root.childNode(withName: "htAMPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAvocadoRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMPShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAvocadoRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAvocadoRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
