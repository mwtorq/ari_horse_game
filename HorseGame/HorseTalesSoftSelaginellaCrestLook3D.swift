import SceneKit
import UIKit

/// Soft HT SoftSelaginellaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSelaginellaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJaaBlooms(on: root)
        addJaaStems(on: root)
        addJaaLeaves(on: root)
        addJaaBees(on: root)
        addJaaDew(on: root)
        addJaaGrass(on: root)
        addJaaButterfly(on: root)
        addJaaStone(on: root)
        addJaaSoil(on: root)
        addJaaCloth(on: root)
        addJaaBase(on: root)
        addJaaShadow(on: root)
        polishSoftSelaginellaCrestMaterials(on: root)
    }

    private static func addJaaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJaaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaaBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSelaginellaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJaaStems(on root: SCNNode) {
        if root.childNode(withName: "htJaaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaaStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSelaginellaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJaaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJaaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaaLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSelaginellaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJaaBees(on root: SCNNode) {
        if root.childNode(withName: "htJaaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaaBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSelaginellaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJaaDew(on root: SCNNode) {
        if root.childNode(withName: "htJaaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaaDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSelaginellaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJaaGrass(on root: SCNNode) {
        if root.childNode(withName: "htJaaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaaGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSelaginellaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJaaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJaaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaaButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSelaginellaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJaaStone(on root: SCNNode) {
        if root.childNode(withName: "htJaaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaaStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSelaginellaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJaaSoil(on root: SCNNode) {
        if root.childNode(withName: "htJaaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaaSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSelaginellaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJaaCloth(on root: SCNNode) {
        if root.childNode(withName: "htJaaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaaCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSelaginellaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJaaBase(on root: SCNNode) {
        if root.childNode(withName: "htJaaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaaBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSelaginellaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJaaShadow(on root: SCNNode) {
        if root.childNode(withName: "htJaaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJaaShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSelaginellaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSelaginellaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
