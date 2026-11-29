import SceneKit
import UIKit

/// Soft HT SoftYellowBrainfungusCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYellowBrainfungusCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIawBlooms(on: root)
        addIawStems(on: root)
        addIawLeaves(on: root)
        addIawBees(on: root)
        addIawDew(on: root)
        addIawGrass(on: root)
        addIawButterfly(on: root)
        addIawStone(on: root)
        addIawSoil(on: root)
        addIawCloth(on: root)
        addIawBase(on: root)
        addIawShadow(on: root)
        polishSoftYellowBrainfungusCrestMaterials(on: root)
    }

    private static func addIawBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIawBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIawBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softYellowBrainfungusCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIawStems(on root: SCNNode) {
        if root.childNode(withName: "htIawStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIawStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softYellowBrainfungusCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIawLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIawLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIawLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softYellowBrainfungusCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIawBees(on root: SCNNode) {
        if root.childNode(withName: "htIawBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIawBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softYellowBrainfungusCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIawDew(on root: SCNNode) {
        if root.childNode(withName: "htIawDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIawDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softYellowBrainfungusCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIawGrass(on root: SCNNode) {
        if root.childNode(withName: "htIawGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIawGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softYellowBrainfungusCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIawButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIawButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIawButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softYellowBrainfungusCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIawStone(on root: SCNNode) {
        if root.childNode(withName: "htIawStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIawStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softYellowBrainfungusCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIawSoil(on root: SCNNode) {
        if root.childNode(withName: "htIawSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIawSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softYellowBrainfungusCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIawCloth(on root: SCNNode) {
        if root.childNode(withName: "htIawCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIawCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softYellowBrainfungusCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIawBase(on root: SCNNode) {
        if root.childNode(withName: "htIawBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIawBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softYellowBrainfungusCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIawShadow(on root: SCNNode) {
        if root.childNode(withName: "htIawShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIawShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softYellowBrainfungusCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYellowBrainfungusCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
