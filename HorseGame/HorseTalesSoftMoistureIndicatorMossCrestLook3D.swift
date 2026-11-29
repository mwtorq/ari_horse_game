import SceneKit
import UIKit

/// Soft HT SoftMoistureIndicatorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMoistureIndicatorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMPBlooms(on: root)
        addEMPStems(on: root)
        addEMPLeaves(on: root)
        addEMPBees(on: root)
        addEMPDew(on: root)
        addEMPGrass(on: root)
        addEMPButterfly(on: root)
        addEMPStone(on: root)
        addEMPSoil(on: root)
        addEMPCloth(on: root)
        addEMPBase(on: root)
        addEMPShadow(on: root)
        polishSoftMoistureIndicatorMossCrestMaterials(on: root)
    }

    private static func addEMPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMoistureIndicatorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMPStems(on root: SCNNode) {
        if root.childNode(withName: "htEMPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMoistureIndicatorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMoistureIndicatorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMPBees(on root: SCNNode) {
        if root.childNode(withName: "htEMPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMoistureIndicatorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMPDew(on root: SCNNode) {
        if root.childNode(withName: "htEMPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMoistureIndicatorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMoistureIndicatorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMoistureIndicatorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMPStone(on root: SCNNode) {
        if root.childNode(withName: "htEMPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMoistureIndicatorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMoistureIndicatorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMoistureIndicatorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMPBase(on root: SCNNode) {
        if root.childNode(withName: "htEMPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMoistureIndicatorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMoistureIndicatorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMoistureIndicatorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
