import SceneKit
import UIKit

/// Soft HT SoftSmallheadedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSmallheadedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSmhBlooms(on: root)
        addSmhStems(on: root)
        addSmhLeaves(on: root)
        addSmhBees(on: root)
        addSmhDew(on: root)
        addSmhGrass(on: root)
        addSmhButterfly(on: root)
        addSmhStone(on: root)
        addSmhSoil(on: root)
        addSmhCloth(on: root)
        addSmhBase(on: root)
        addSmhShadow(on: root)
        polishSoftSmallheadedCrestMaterials(on: root)
    }

    private static func addSmhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmhBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSmallheadedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmhStems(on root: SCNNode) {
        if root.childNode(withName: "htSmhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmhStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSmallheadedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmhLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSmallheadedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmhBees(on root: SCNNode) {
        if root.childNode(withName: "htSmhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmhBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSmallheadedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmhDew(on root: SCNNode) {
        if root.childNode(withName: "htSmhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmhDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSmallheadedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmhGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmhGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSmallheadedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmhButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSmallheadedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmhStone(on root: SCNNode) {
        if root.childNode(withName: "htSmhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmhStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSmallheadedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmhSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmhSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmallheadedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmhCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmhCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmallheadedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmhBase(on root: SCNNode) {
        if root.childNode(withName: "htSmhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmhBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmallheadedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmhShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmhShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSmallheadedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSmallheadedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
