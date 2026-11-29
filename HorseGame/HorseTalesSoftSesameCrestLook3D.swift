import SceneKit
import UIKit

/// Soft HT SoftSesameCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSesameCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSsmBlooms(on: root)
        addSsmStems(on: root)
        addSsmLeaves(on: root)
        addSsmBees(on: root)
        addSsmDew(on: root)
        addSsmGrass(on: root)
        addSsmButterfly(on: root)
        addSsmStone(on: root)
        addSsmSoil(on: root)
        addSsmCloth(on: root)
        addSsmBase(on: root)
        addSsmShadow(on: root)
        polishSoftSesameCrestMaterials(on: root)
    }

    private static func addSsmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSsmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsmBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSesameCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsmStems(on root: SCNNode) {
        if root.childNode(withName: "htSsmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsmStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSesameCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSsmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsmLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSesameCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSsmBees(on root: SCNNode) {
        if root.childNode(withName: "htSsmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsmBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSesameCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsmDew(on root: SCNNode) {
        if root.childNode(withName: "htSsmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsmDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSesameCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSsmGrass(on root: SCNNode) {
        if root.childNode(withName: "htSsmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsmGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSesameCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSsmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSsmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsmButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSesameCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsmStone(on root: SCNNode) {
        if root.childNode(withName: "htSsmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsmStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSesameCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsmSoil(on root: SCNNode) {
        if root.childNode(withName: "htSsmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsmSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSesameCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsmCloth(on root: SCNNode) {
        if root.childNode(withName: "htSsmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsmCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSesameCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsmBase(on root: SCNNode) {
        if root.childNode(withName: "htSsmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsmBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSesameCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsmShadow(on root: SCNNode) {
        if root.childNode(withName: "htSsmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsmShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSesameCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSesameCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
