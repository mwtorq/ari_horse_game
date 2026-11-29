import SceneKit
import UIKit

/// Soft HT SoftSideoatsGramaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSideoatsGramaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSqpBlooms(on: root)
        addSqpStems(on: root)
        addSqpLeaves(on: root)
        addSqpBees(on: root)
        addSqpDew(on: root)
        addSqpGrass(on: root)
        addSqpButterfly(on: root)
        addSqpStone(on: root)
        addSqpSoil(on: root)
        addSqpCloth(on: root)
        addSqpBase(on: root)
        addSqpShadow(on: root)
        polishSoftSideoatsGramaCrestMaterials(on: root)
    }

    private static func addSqpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSqpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqpBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSideoatsGramaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqpStems(on root: SCNNode) {
        if root.childNode(withName: "htSqpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqpStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSideoatsGramaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSqpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqpLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSideoatsGramaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSqpBees(on root: SCNNode) {
        if root.childNode(withName: "htSqpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqpBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSideoatsGramaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqpDew(on root: SCNNode) {
        if root.childNode(withName: "htSqpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqpDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSideoatsGramaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSqpGrass(on root: SCNNode) {
        if root.childNode(withName: "htSqpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqpGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSideoatsGramaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSqpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSqpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqpButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSideoatsGramaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqpStone(on root: SCNNode) {
        if root.childNode(withName: "htSqpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqpStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSideoatsGramaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqpSoil(on root: SCNNode) {
        if root.childNode(withName: "htSqpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqpSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSideoatsGramaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqpCloth(on root: SCNNode) {
        if root.childNode(withName: "htSqpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqpCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSideoatsGramaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqpBase(on root: SCNNode) {
        if root.childNode(withName: "htSqpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqpBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSideoatsGramaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqpShadow(on root: SCNNode) {
        if root.childNode(withName: "htSqpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqpShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSideoatsGramaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSideoatsGramaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
