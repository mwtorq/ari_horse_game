import SceneKit
import UIKit

/// Soft HT SoftMolarForcepsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMolarForcepsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMPBlooms(on: root)
        addCMPStems(on: root)
        addCMPLeaves(on: root)
        addCMPBees(on: root)
        addCMPDew(on: root)
        addCMPGrass(on: root)
        addCMPButterfly(on: root)
        addCMPStone(on: root)
        addCMPSoil(on: root)
        addCMPCloth(on: root)
        addCMPBase(on: root)
        addCMPShadow(on: root)
        polishSoftMolarForcepsMossCrestMaterials(on: root)
    }

    private static func addCMPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMPBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMolarForcepsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMPStems(on root: SCNNode) {
        if root.childNode(withName: "htCMPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMPStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMolarForcepsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMPLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMolarForcepsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMPBees(on root: SCNNode) {
        if root.childNode(withName: "htCMPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMPBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMolarForcepsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMPDew(on root: SCNNode) {
        if root.childNode(withName: "htCMPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMPDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMolarForcepsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMPGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMolarForcepsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMPButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMolarForcepsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMPStone(on root: SCNNode) {
        if root.childNode(withName: "htCMPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMPStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMolarForcepsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMPSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMolarForcepsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMPCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMolarForcepsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMPBase(on root: SCNNode) {
        if root.childNode(withName: "htCMPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMPBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMolarForcepsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMPShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMolarForcepsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMolarForcepsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
