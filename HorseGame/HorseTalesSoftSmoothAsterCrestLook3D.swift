import SceneKit
import UIKit

/// Soft HT SoftSmoothAsterCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSmoothAsterCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSmcBlooms(on: root)
        addSmcStems(on: root)
        addSmcLeaves(on: root)
        addSmcBees(on: root)
        addSmcDew(on: root)
        addSmcGrass(on: root)
        addSmcButterfly(on: root)
        addSmcStone(on: root)
        addSmcSoil(on: root)
        addSmcCloth(on: root)
        addSmcBase(on: root)
        addSmcShadow(on: root)
        polishSoftSmoothAsterCrestMaterials(on: root)
    }

    private static func addSmcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSmcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmcBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSmoothAsterCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmcStems(on root: SCNNode) {
        if root.childNode(withName: "htSmcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmcStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSmoothAsterCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSmcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmcLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSmoothAsterCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSmcBees(on root: SCNNode) {
        if root.childNode(withName: "htSmcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmcBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSmoothAsterCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmcDew(on root: SCNNode) {
        if root.childNode(withName: "htSmcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmcDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSmoothAsterCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSmcGrass(on root: SCNNode) {
        if root.childNode(withName: "htSmcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmcGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSmoothAsterCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSmcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSmcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmcButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSmoothAsterCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSmcStone(on root: SCNNode) {
        if root.childNode(withName: "htSmcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmcStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSmoothAsterCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSmcSoil(on root: SCNNode) {
        if root.childNode(withName: "htSmcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmcSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSmoothAsterCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmcCloth(on root: SCNNode) {
        if root.childNode(withName: "htSmcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmcCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSmoothAsterCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmcBase(on root: SCNNode) {
        if root.childNode(withName: "htSmcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmcBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSmoothAsterCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSmcShadow(on root: SCNNode) {
        if root.childNode(withName: "htSmcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSmcShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSmoothAsterCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSmoothAsterCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
