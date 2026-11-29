import SceneKit
import UIKit

/// Soft HT SoftSummerTanagerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSummerTanagerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJKBlooms(on: root)
        addBJKStems(on: root)
        addBJKLeaves(on: root)
        addBJKBees(on: root)
        addBJKDew(on: root)
        addBJKGrass(on: root)
        addBJKButterfly(on: root)
        addBJKStone(on: root)
        addBJKSoil(on: root)
        addBJKCloth(on: root)
        addBJKBase(on: root)
        addBJKShadow(on: root)
        polishSoftSummerTanagerMossCrestMaterials(on: root)
    }

    private static func addBJKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSummerTanagerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJKStems(on root: SCNNode) {
        if root.childNode(withName: "htBJKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSummerTanagerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSummerTanagerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJKBees(on root: SCNNode) {
        if root.childNode(withName: "htBJKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSummerTanagerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJKDew(on root: SCNNode) {
        if root.childNode(withName: "htBJKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSummerTanagerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSummerTanagerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSummerTanagerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJKStone(on root: SCNNode) {
        if root.childNode(withName: "htBJKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSummerTanagerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSummerTanagerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSummerTanagerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJKBase(on root: SCNNode) {
        if root.childNode(withName: "htBJKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSummerTanagerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSummerTanagerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSummerTanagerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
