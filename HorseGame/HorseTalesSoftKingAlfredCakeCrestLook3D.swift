import SceneKit
import UIKit

/// Soft HT SoftKingAlfredCakeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKingAlfredCakeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYawBlooms(on: root)
        addYawStems(on: root)
        addYawLeaves(on: root)
        addYawBees(on: root)
        addYawDew(on: root)
        addYawGrass(on: root)
        addYawButterfly(on: root)
        addYawStone(on: root)
        addYawSoil(on: root)
        addYawCloth(on: root)
        addYawBase(on: root)
        addYawShadow(on: root)
        polishSoftKingAlfredCakeCrestMaterials(on: root)
    }

    private static func addYawBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYawBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYawBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softKingAlfredCakeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYawStems(on root: SCNNode) {
        if root.childNode(withName: "htYawStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYawStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softKingAlfredCakeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYawLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYawLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYawLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softKingAlfredCakeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYawBees(on root: SCNNode) {
        if root.childNode(withName: "htYawBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYawBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softKingAlfredCakeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYawDew(on root: SCNNode) {
        if root.childNode(withName: "htYawDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYawDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softKingAlfredCakeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYawGrass(on root: SCNNode) {
        if root.childNode(withName: "htYawGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYawGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softKingAlfredCakeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYawButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYawButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYawButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softKingAlfredCakeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYawStone(on root: SCNNode) {
        if root.childNode(withName: "htYawStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYawStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softKingAlfredCakeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYawSoil(on root: SCNNode) {
        if root.childNode(withName: "htYawSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYawSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKingAlfredCakeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYawCloth(on root: SCNNode) {
        if root.childNode(withName: "htYawCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYawCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKingAlfredCakeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYawBase(on root: SCNNode) {
        if root.childNode(withName: "htYawBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYawBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKingAlfredCakeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYawShadow(on root: SCNNode) {
        if root.childNode(withName: "htYawShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYawShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKingAlfredCakeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKingAlfredCakeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
