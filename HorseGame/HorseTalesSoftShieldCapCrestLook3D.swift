import SceneKit
import UIKit

/// Soft HT SoftShieldCapCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldCapCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addShkBlooms(on: root)
        addShkStems(on: root)
        addShkLeaves(on: root)
        addShkBees(on: root)
        addShkDew(on: root)
        addShkGrass(on: root)
        addShkButterfly(on: root)
        addShkStone(on: root)
        addShkSoil(on: root)
        addShkCloth(on: root)
        addShkBase(on: root)
        addShkShadow(on: root)
        polishSoftShieldCapCrestMaterials(on: root)
    }

    private static func addShkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShkBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldCapCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShkStems(on root: SCNNode) {
        if root.childNode(withName: "htShkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShkStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldCapCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShkLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldCapCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShkBees(on root: SCNNode) {
        if root.childNode(withName: "htShkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShkBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldCapCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShkDew(on root: SCNNode) {
        if root.childNode(withName: "htShkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShkDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldCapCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShkGrass(on root: SCNNode) {
        if root.childNode(withName: "htShkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShkGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldCapCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShkButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldCapCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShkStone(on root: SCNNode) {
        if root.childNode(withName: "htShkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShkStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldCapCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShkSoil(on root: SCNNode) {
        if root.childNode(withName: "htShkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShkSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldCapCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShkCloth(on root: SCNNode) {
        if root.childNode(withName: "htShkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShkCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldCapCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShkBase(on root: SCNNode) {
        if root.childNode(withName: "htShkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShkBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldCapCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShkShadow(on root: SCNNode) {
        if root.childNode(withName: "htShkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShkShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldCapCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldCapCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
