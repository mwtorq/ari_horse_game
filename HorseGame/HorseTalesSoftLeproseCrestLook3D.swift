import SceneKit
import UIKit

/// Soft HT SoftLeproseCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeproseCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLepBlooms(on: root)
        addLepStems(on: root)
        addLepLeaves(on: root)
        addLepBees(on: root)
        addLepDew(on: root)
        addLepGrass(on: root)
        addLepButterfly(on: root)
        addLepStone(on: root)
        addLepSoil(on: root)
        addLepCloth(on: root)
        addLepBase(on: root)
        addLepShadow(on: root)
        polishSoftLeproseCrestMaterials(on: root)
    }

    private static func addLepBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLepBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLepBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeproseCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLepStems(on root: SCNNode) {
        if root.childNode(withName: "htLepStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLepStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeproseCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLepLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLepLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLepLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeproseCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLepBees(on root: SCNNode) {
        if root.childNode(withName: "htLepBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLepBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeproseCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLepDew(on root: SCNNode) {
        if root.childNode(withName: "htLepDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLepDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeproseCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLepGrass(on root: SCNNode) {
        if root.childNode(withName: "htLepGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLepGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeproseCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLepButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLepButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLepButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeproseCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLepStone(on root: SCNNode) {
        if root.childNode(withName: "htLepStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLepStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeproseCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLepSoil(on root: SCNNode) {
        if root.childNode(withName: "htLepSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLepSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeproseCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLepCloth(on root: SCNNode) {
        if root.childNode(withName: "htLepCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLepCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeproseCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLepBase(on root: SCNNode) {
        if root.childNode(withName: "htLepBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLepBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeproseCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLepShadow(on root: SCNNode) {
        if root.childNode(withName: "htLepShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLepShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeproseCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeproseCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
