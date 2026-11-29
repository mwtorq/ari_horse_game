import SceneKit
import UIKit

/// Soft HT SoftCepCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCepCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCepBlooms(on: root)
        addCepStems(on: root)
        addCepLeaves(on: root)
        addCepBees(on: root)
        addCepDew(on: root)
        addCepGrass(on: root)
        addCepButterfly(on: root)
        addCepStone(on: root)
        addCepSoil(on: root)
        addCepCloth(on: root)
        addCepBase(on: root)
        addCepShadow(on: root)
        polishSoftCepCrestMaterials(on: root)
    }

    private static func addCepBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCepBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCepBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCepCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCepStems(on root: SCNNode) {
        if root.childNode(withName: "htCepStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCepStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCepCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCepLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCepLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCepLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCepCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCepBees(on root: SCNNode) {
        if root.childNode(withName: "htCepBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCepBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCepCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCepDew(on root: SCNNode) {
        if root.childNode(withName: "htCepDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCepDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCepCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCepGrass(on root: SCNNode) {
        if root.childNode(withName: "htCepGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCepGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCepCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCepButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCepButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCepButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCepCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCepStone(on root: SCNNode) {
        if root.childNode(withName: "htCepStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCepStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCepCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCepSoil(on root: SCNNode) {
        if root.childNode(withName: "htCepSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCepSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCepCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCepCloth(on root: SCNNode) {
        if root.childNode(withName: "htCepCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCepCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCepCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCepBase(on root: SCNNode) {
        if root.childNode(withName: "htCepBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCepBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCepCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCepShadow(on root: SCNNode) {
        if root.childNode(withName: "htCepShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCepShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCepCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCepCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
