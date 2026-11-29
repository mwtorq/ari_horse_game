import SceneKit
import UIKit

/// Soft HT SoftJetNozzleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJetNozzleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNLBlooms(on: root)
        addDNLStems(on: root)
        addDNLLeaves(on: root)
        addDNLBees(on: root)
        addDNLDew(on: root)
        addDNLGrass(on: root)
        addDNLButterfly(on: root)
        addDNLStone(on: root)
        addDNLSoil(on: root)
        addDNLCloth(on: root)
        addDNLBase(on: root)
        addDNLShadow(on: root)
        polishSoftJetNozzleMossCrestMaterials(on: root)
    }

    private static func addDNLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softJetNozzleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNLStems(on root: SCNNode) {
        if root.childNode(withName: "htDNLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softJetNozzleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softJetNozzleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNLBees(on root: SCNNode) {
        if root.childNode(withName: "htDNLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softJetNozzleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNLDew(on root: SCNNode) {
        if root.childNode(withName: "htDNLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softJetNozzleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softJetNozzleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softJetNozzleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNLStone(on root: SCNNode) {
        if root.childNode(withName: "htDNLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softJetNozzleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJetNozzleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJetNozzleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNLBase(on root: SCNNode) {
        if root.childNode(withName: "htDNLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJetNozzleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJetNozzleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJetNozzleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
