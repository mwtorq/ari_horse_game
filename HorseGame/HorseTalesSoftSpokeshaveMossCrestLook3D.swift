import SceneKit
import UIKit

/// Soft HT SoftSpokeshaveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpokeshaveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCEBlooms(on: root)
        addDCEStems(on: root)
        addDCELeaves(on: root)
        addDCEBees(on: root)
        addDCEDew(on: root)
        addDCEGrass(on: root)
        addDCEButterfly(on: root)
        addDCEStone(on: root)
        addDCESoil(on: root)
        addDCECloth(on: root)
        addDCEBase(on: root)
        addDCEShadow(on: root)
        polishSoftSpokeshaveMossCrestMaterials(on: root)
    }

    private static func addDCEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCEBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpokeshaveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCEStems(on root: SCNNode) {
        if root.childNode(withName: "htDCEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCEStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpokeshaveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCELeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpokeshaveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCEBees(on root: SCNNode) {
        if root.childNode(withName: "htDCEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCEBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpokeshaveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCEDew(on root: SCNNode) {
        if root.childNode(withName: "htDCEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCEDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpokeshaveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCEGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpokeshaveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCEButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpokeshaveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCEStone(on root: SCNNode) {
        if root.childNode(withName: "htDCEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCEStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpokeshaveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCESoil(on root: SCNNode) {
        if root.childNode(withName: "htDCESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCESoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpokeshaveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCECloth(on root: SCNNode) {
        if root.childNode(withName: "htDCECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCECloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpokeshaveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCEBase(on root: SCNNode) {
        if root.childNode(withName: "htDCEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCEBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpokeshaveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCEShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpokeshaveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpokeshaveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
