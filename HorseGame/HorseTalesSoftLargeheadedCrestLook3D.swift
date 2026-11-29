import SceneKit
import UIKit

/// Soft HT SoftLargeheadedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLargeheadedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLhcBlooms(on: root)
        addLhcStems(on: root)
        addLhcLeaves(on: root)
        addLhcBees(on: root)
        addLhcDew(on: root)
        addLhcGrass(on: root)
        addLhcButterfly(on: root)
        addLhcStone(on: root)
        addLhcSoil(on: root)
        addLhcCloth(on: root)
        addLhcBase(on: root)
        addLhcShadow(on: root)
        polishSoftLargeheadedCrestMaterials(on: root)
    }

    private static func addLhcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLhcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhcBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLargeheadedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLhcStems(on root: SCNNode) {
        if root.childNode(withName: "htLhcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhcStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLargeheadedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLhcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLhcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhcLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLargeheadedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLhcBees(on root: SCNNode) {
        if root.childNode(withName: "htLhcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhcBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLargeheadedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLhcDew(on root: SCNNode) {
        if root.childNode(withName: "htLhcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhcDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLargeheadedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLhcGrass(on root: SCNNode) {
        if root.childNode(withName: "htLhcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhcGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLargeheadedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLhcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLhcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhcButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLargeheadedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLhcStone(on root: SCNNode) {
        if root.childNode(withName: "htLhcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhcStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLargeheadedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLhcSoil(on root: SCNNode) {
        if root.childNode(withName: "htLhcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhcSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLargeheadedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLhcCloth(on root: SCNNode) {
        if root.childNode(withName: "htLhcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhcCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLargeheadedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLhcBase(on root: SCNNode) {
        if root.childNode(withName: "htLhcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhcBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLargeheadedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLhcShadow(on root: SCNNode) {
        if root.childNode(withName: "htLhcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhcShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLargeheadedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLargeheadedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
