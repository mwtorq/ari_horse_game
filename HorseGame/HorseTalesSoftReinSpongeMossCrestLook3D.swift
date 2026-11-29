import SceneKit
import UIKit

/// Soft HT SoftReinSpongeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinSpongeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUPBlooms(on: root)
        addHUPStems(on: root)
        addHUPLeaves(on: root)
        addHUPBees(on: root)
        addHUPDew(on: root)
        addHUPGrass(on: root)
        addHUPButterfly(on: root)
        addHUPStone(on: root)
        addHUPSoil(on: root)
        addHUPCloth(on: root)
        addHUPBase(on: root)
        addHUPShadow(on: root)
        polishSoftReinSpongeMossCrestMaterials(on: root)
    }

    private static func addHUPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinSpongeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUPStems(on root: SCNNode) {
        if root.childNode(withName: "htHUPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinSpongeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinSpongeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUPBees(on root: SCNNode) {
        if root.childNode(withName: "htHUPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinSpongeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUPDew(on root: SCNNode) {
        if root.childNode(withName: "htHUPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinSpongeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinSpongeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinSpongeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUPStone(on root: SCNNode) {
        if root.childNode(withName: "htHUPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinSpongeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReinSpongeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReinSpongeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUPBase(on root: SCNNode) {
        if root.childNode(withName: "htHUPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReinSpongeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReinSpongeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinSpongeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
