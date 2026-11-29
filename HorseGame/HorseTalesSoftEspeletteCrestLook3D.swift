import SceneKit
import UIKit

/// Soft HT SoftEspeletteCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEspeletteCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addImmBlooms(on: root)
        addImmStems(on: root)
        addImmLeaves(on: root)
        addImmBees(on: root)
        addImmDew(on: root)
        addImmGrass(on: root)
        addImmButterfly(on: root)
        addImmStone(on: root)
        addImmSoil(on: root)
        addImmCloth(on: root)
        addImmBase(on: root)
        addImmShadow(on: root)
        polishSoftEspeletteCrestMaterials(on: root)
    }

    private static func addImmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htImmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImmBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softEspeletteCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addImmStems(on root: SCNNode) {
        if root.childNode(withName: "htImmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImmStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softEspeletteCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addImmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htImmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImmLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softEspeletteCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addImmBees(on root: SCNNode) {
        if root.childNode(withName: "htImmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImmBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softEspeletteCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addImmDew(on root: SCNNode) {
        if root.childNode(withName: "htImmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImmDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softEspeletteCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addImmGrass(on root: SCNNode) {
        if root.childNode(withName: "htImmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImmGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softEspeletteCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addImmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htImmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImmButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softEspeletteCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addImmStone(on root: SCNNode) {
        if root.childNode(withName: "htImmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImmStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softEspeletteCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addImmSoil(on root: SCNNode) {
        if root.childNode(withName: "htImmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImmSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEspeletteCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addImmCloth(on root: SCNNode) {
        if root.childNode(withName: "htImmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImmCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEspeletteCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addImmBase(on root: SCNNode) {
        if root.childNode(withName: "htImmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImmBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEspeletteCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addImmShadow(on root: SCNNode) {
        if root.childNode(withName: "htImmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImmShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEspeletteCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEspeletteCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
