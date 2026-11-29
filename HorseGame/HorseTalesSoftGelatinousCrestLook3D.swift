import SceneKit
import UIKit

/// Soft HT SoftGelatinousCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGelatinousCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGelBlooms(on: root)
        addGelStems(on: root)
        addGelLeaves(on: root)
        addGelBees(on: root)
        addGelDew(on: root)
        addGelGrass(on: root)
        addGelButterfly(on: root)
        addGelStone(on: root)
        addGelSoil(on: root)
        addGelCloth(on: root)
        addGelBase(on: root)
        addGelShadow(on: root)
        polishSoftGelatinousCrestMaterials(on: root)
    }

    private static func addGelBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGelBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGelBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGelatinousCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGelStems(on root: SCNNode) {
        if root.childNode(withName: "htGelStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGelStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGelatinousCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGelLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGelLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGelLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGelatinousCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGelBees(on root: SCNNode) {
        if root.childNode(withName: "htGelBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGelBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGelatinousCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGelDew(on root: SCNNode) {
        if root.childNode(withName: "htGelDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGelDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGelatinousCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGelGrass(on root: SCNNode) {
        if root.childNode(withName: "htGelGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGelGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGelatinousCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGelButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGelButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGelButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGelatinousCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGelStone(on root: SCNNode) {
        if root.childNode(withName: "htGelStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGelStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGelatinousCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGelSoil(on root: SCNNode) {
        if root.childNode(withName: "htGelSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGelSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGelatinousCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGelCloth(on root: SCNNode) {
        if root.childNode(withName: "htGelCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGelCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGelatinousCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGelBase(on root: SCNNode) {
        if root.childNode(withName: "htGelBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGelBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGelatinousCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGelShadow(on root: SCNNode) {
        if root.childNode(withName: "htGelShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGelShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGelatinousCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGelatinousCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
