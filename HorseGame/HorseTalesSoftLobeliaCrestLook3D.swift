import SceneKit
import UIKit

/// Soft HT SoftLobeliaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLobeliaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLbcBlooms(on: root)
        addLbcStems(on: root)
        addLbcLeaves(on: root)
        addLbcBees(on: root)
        addLbcDew(on: root)
        addLbcGrass(on: root)
        addLbcButterfly(on: root)
        addLbcStone(on: root)
        addLbcSoil(on: root)
        addLbcCloth(on: root)
        addLbcBase(on: root)
        addLbcShadow(on: root)
        polishSoftLobeliaCrestMaterials(on: root)
    }

    private static func addLbcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLbcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbcBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLobeliaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbcStems(on root: SCNNode) {
        if root.childNode(withName: "htLbcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbcStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLobeliaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLbcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbcLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLobeliaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLbcBees(on root: SCNNode) {
        if root.childNode(withName: "htLbcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbcBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLobeliaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbcDew(on root: SCNNode) {
        if root.childNode(withName: "htLbcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbcDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLobeliaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLbcGrass(on root: SCNNode) {
        if root.childNode(withName: "htLbcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbcGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLobeliaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLbcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLbcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbcButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLobeliaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbcStone(on root: SCNNode) {
        if root.childNode(withName: "htLbcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbcStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLobeliaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbcSoil(on root: SCNNode) {
        if root.childNode(withName: "htLbcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbcSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLobeliaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbcCloth(on root: SCNNode) {
        if root.childNode(withName: "htLbcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbcCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLobeliaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbcBase(on root: SCNNode) {
        if root.childNode(withName: "htLbcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbcBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLobeliaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbcShadow(on root: SCNNode) {
        if root.childNode(withName: "htLbcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbcShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLobeliaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLobeliaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
