import SceneKit
import UIKit

/// Soft HT SoftGroundCedarCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroundCedarCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNaaBlooms(on: root)
        addNaaStems(on: root)
        addNaaLeaves(on: root)
        addNaaBees(on: root)
        addNaaDew(on: root)
        addNaaGrass(on: root)
        addNaaButterfly(on: root)
        addNaaStone(on: root)
        addNaaSoil(on: root)
        addNaaCloth(on: root)
        addNaaBase(on: root)
        addNaaShadow(on: root)
        polishSoftGroundCedarCrestMaterials(on: root)
    }

    private static func addNaaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNaaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaaBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroundCedarCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNaaStems(on root: SCNNode) {
        if root.childNode(withName: "htNaaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaaStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroundCedarCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNaaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNaaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaaLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroundCedarCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNaaBees(on root: SCNNode) {
        if root.childNode(withName: "htNaaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaaBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroundCedarCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNaaDew(on root: SCNNode) {
        if root.childNode(withName: "htNaaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaaDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroundCedarCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNaaGrass(on root: SCNNode) {
        if root.childNode(withName: "htNaaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaaGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroundCedarCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNaaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNaaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaaButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroundCedarCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNaaStone(on root: SCNNode) {
        if root.childNode(withName: "htNaaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaaStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroundCedarCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNaaSoil(on root: SCNNode) {
        if root.childNode(withName: "htNaaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaaSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroundCedarCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNaaCloth(on root: SCNNode) {
        if root.childNode(withName: "htNaaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaaCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroundCedarCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNaaBase(on root: SCNNode) {
        if root.childNode(withName: "htNaaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaaBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroundCedarCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNaaShadow(on root: SCNNode) {
        if root.childNode(withName: "htNaaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNaaShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGroundCedarCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroundCedarCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
