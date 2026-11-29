import SceneKit
import UIKit

/// Soft HT SoftTonkaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTonkaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTnkBlooms(on: root)
        addTnkStems(on: root)
        addTnkLeaves(on: root)
        addTnkBees(on: root)
        addTnkDew(on: root)
        addTnkGrass(on: root)
        addTnkButterfly(on: root)
        addTnkStone(on: root)
        addTnkSoil(on: root)
        addTnkCloth(on: root)
        addTnkBase(on: root)
        addTnkShadow(on: root)
        polishSoftTonkaCrestMaterials(on: root)
    }

    private static func addTnkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTnkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnkBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTonkaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTnkStems(on root: SCNNode) {
        if root.childNode(withName: "htTnkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnkStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTonkaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTnkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTnkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnkLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTonkaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTnkBees(on root: SCNNode) {
        if root.childNode(withName: "htTnkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnkBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTonkaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTnkDew(on root: SCNNode) {
        if root.childNode(withName: "htTnkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnkDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTonkaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTnkGrass(on root: SCNNode) {
        if root.childNode(withName: "htTnkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnkGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTonkaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTnkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTnkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnkButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTonkaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTnkStone(on root: SCNNode) {
        if root.childNode(withName: "htTnkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnkStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTonkaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTnkSoil(on root: SCNNode) {
        if root.childNode(withName: "htTnkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnkSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTonkaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTnkCloth(on root: SCNNode) {
        if root.childNode(withName: "htTnkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnkCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTonkaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTnkBase(on root: SCNNode) {
        if root.childNode(withName: "htTnkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnkBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTonkaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTnkShadow(on root: SCNNode) {
        if root.childNode(withName: "htTnkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTnkShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTonkaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTonkaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
