import SceneKit
import UIKit

/// Soft HT SoftCayenneCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCayenneCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCazBlooms(on: root)
        addCazStems(on: root)
        addCazLeaves(on: root)
        addCazBees(on: root)
        addCazDew(on: root)
        addCazGrass(on: root)
        addCazButterfly(on: root)
        addCazStone(on: root)
        addCazSoil(on: root)
        addCazCloth(on: root)
        addCazBase(on: root)
        addCazShadow(on: root)
        polishSoftCayenneCrestMaterials(on: root)
    }

    private static func addCazBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCazBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCazBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCayenneCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCazStems(on root: SCNNode) {
        if root.childNode(withName: "htCazStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCazStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCayenneCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCazLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCazLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCazLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCayenneCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCazBees(on root: SCNNode) {
        if root.childNode(withName: "htCazBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCazBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCayenneCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCazDew(on root: SCNNode) {
        if root.childNode(withName: "htCazDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCazDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCayenneCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCazGrass(on root: SCNNode) {
        if root.childNode(withName: "htCazGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCazGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCayenneCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCazButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCazButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCazButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCayenneCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCazStone(on root: SCNNode) {
        if root.childNode(withName: "htCazStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCazStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCayenneCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCazSoil(on root: SCNNode) {
        if root.childNode(withName: "htCazSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCazSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCayenneCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCazCloth(on root: SCNNode) {
        if root.childNode(withName: "htCazCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCazCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCayenneCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCazBase(on root: SCNNode) {
        if root.childNode(withName: "htCazBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCazBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCayenneCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCazShadow(on root: SCNNode) {
        if root.childNode(withName: "htCazShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCazShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCayenneCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCayenneCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
