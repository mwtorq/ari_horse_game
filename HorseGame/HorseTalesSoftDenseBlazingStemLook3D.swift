import SceneKit
import UIKit

/// Soft HT SoftDenseBlazingStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDenseBlazingStemLook3D {

    static func applyAll(on root: SCNNode) {
        addDbsBlooms(on: root)
        addDbsStems(on: root)
        addDbsLeaves(on: root)
        addDbsBees(on: root)
        addDbsDew(on: root)
        addDbsGrass(on: root)
        addDbsButterfly(on: root)
        addDbsStone(on: root)
        addDbsSoil(on: root)
        addDbsCloth(on: root)
        addDbsBase(on: root)
        addDbsShadow(on: root)
        polishSoftDenseBlazingStemMaterials(on: root)
    }

    private static func addDbsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDbsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDenseBlazingStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbsStems(on root: SCNNode) {
        if root.childNode(withName: "htDbsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDenseBlazingStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDbsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDbsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDenseBlazingStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.52)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDbsBees(on root: SCNNode) {
        if root.childNode(withName: "htDbsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDenseBlazingStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbsDew(on root: SCNNode) {
        if root.childNode(withName: "htDbsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDenseBlazingStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.62)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDbsGrass(on root: SCNNode) {
        if root.childNode(withName: "htDbsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDenseBlazingStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.47)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDbsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDbsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDenseBlazingStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDbsStone(on root: SCNNode) {
        if root.childNode(withName: "htDbsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDenseBlazingStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.72)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDbsSoil(on root: SCNNode) {
        if root.childNode(withName: "htDbsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDenseBlazingStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbsCloth(on root: SCNNode) {
        if root.childNode(withName: "htDbsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDenseBlazingStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbsBase(on root: SCNNode) {
        if root.childNode(withName: "htDbsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDenseBlazingStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDbsShadow(on root: SCNNode) {
        if root.childNode(withName: "htDbsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDbsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDenseBlazingStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDenseBlazingStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
