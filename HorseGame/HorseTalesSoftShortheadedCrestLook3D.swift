import SceneKit
import UIKit

/// Soft HT SoftShortheadedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShortheadedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addShcBlooms(on: root)
        addShcStems(on: root)
        addShcLeaves(on: root)
        addShcBees(on: root)
        addShcDew(on: root)
        addShcGrass(on: root)
        addShcButterfly(on: root)
        addShcStone(on: root)
        addShcSoil(on: root)
        addShcCloth(on: root)
        addShcBase(on: root)
        addShcShadow(on: root)
        polishSoftShortheadedCrestMaterials(on: root)
    }

    private static func addShcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShcBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softShortheadedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShcStems(on root: SCNNode) {
        if root.childNode(withName: "htShcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShcStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softShortheadedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShcLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softShortheadedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShcBees(on root: SCNNode) {
        if root.childNode(withName: "htShcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShcBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softShortheadedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShcDew(on root: SCNNode) {
        if root.childNode(withName: "htShcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShcDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softShortheadedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShcGrass(on root: SCNNode) {
        if root.childNode(withName: "htShcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShcGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softShortheadedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShcButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softShortheadedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShcStone(on root: SCNNode) {
        if root.childNode(withName: "htShcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShcStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softShortheadedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShcSoil(on root: SCNNode) {
        if root.childNode(withName: "htShcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShcSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShortheadedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShcCloth(on root: SCNNode) {
        if root.childNode(withName: "htShcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShcCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShortheadedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShcBase(on root: SCNNode) {
        if root.childNode(withName: "htShcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShcBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShortheadedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShcShadow(on root: SCNNode) {
        if root.childNode(withName: "htShcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShcShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShortheadedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShortheadedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
