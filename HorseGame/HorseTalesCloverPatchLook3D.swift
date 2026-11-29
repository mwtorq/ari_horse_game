import SceneKit
import UIKit

/// Soft HT CloverPatch accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCloverPatchLook3D {

    static func applyAll(on root: SCNNode) {
        addCloverLeaves(on: root)
        addCloverStems(on: root)
        addCloverBlooms(on: root)
        addCloverBees(on: root)
        addCloverDew(on: root)
        addCloverGrass(on: root)
        addCloverLadybug(on: root)
        addCloverStone(on: root)
        addCloverSoil(on: root)
        addCloverCloth(on: root)
        addCloverBase(on: root)
        addCloverShadow(on: root)
        polishCloverPatchMaterials(on: root)
    }

    private static func addCloverLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCloverLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCloverLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let l = GeometryKit3D.cloverPatchLeaf(index: i)
            l.position = SCNVector3(p.x + 0.4 + Float(i % 4) * 0.12, 0.08, p.z + 0.3 + Float(i / 4) * 0.12)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCloverStems(on root: SCNNode) {
        if root.childNode(withName: "htCloverStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCloverStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let s = GeometryKit3D.cloverPatchStem(index: i)
            s.position = SCNVector3(p.x + 0.4 + Float(i % 4) * 0.12, 0.04, p.z + 0.3 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addCloverBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCloverBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCloverBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let b = GeometryKit3D.cloverPatchBloom(index: i)
            b.position = SCNVector3(p.x + 0.45 + Float(i) * 0.1, 0.14, p.z + 0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCloverBees(on root: SCNNode) {
        if root.childNode(withName: "htCloverBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCloverBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.cloverPatchBee(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i) * 0.12, 0.25, p.z + 0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCloverDew(on root: SCNNode) {
        if root.childNode(withName: "htCloverDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCloverDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.cloverPatchDew(index: i)
            d.position = SCNVector3(p.x + 0.42 + Float(i) * 0.08, 0.12, p.z + 0.32)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCloverGrass(on root: SCNNode) {
        if root.childNode(withName: "htCloverGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCloverGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.cloverPatchGrass(index: i)
            g.position = SCNVector3(p.x + 0.35 + Float(i) * 0.1, 0.1, p.z + 0.25)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCloverLadybug(on root: SCNNode) {
        if root.childNode(withName: "htCloverLadybug", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCloverLadybug"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let l = GeometryKit3D.cloverPatchLadybug(index: i)
            l.position = SCNVector3(p.x + 0.55 + Float(i) * 0.15, 0.1, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCloverStone(on root: SCNNode) {
        if root.childNode(withName: "htCloverStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCloverStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let s = GeometryKit3D.cloverPatchStone(index: i)
            s.position = SCNVector3(p.x + 0.3 + Float(i) * 0.18, 0.05, p.z + 0.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addCloverSoil(on root: SCNNode) {
        if root.childNode(withName: "htCloverSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCloverSoil"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.cloverPatchSoil()
        s.position = SCNVector3(p.x + 0.55, 0.03, p.z + 0.35)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addCloverCloth(on root: SCNNode) {
        if root.childNode(withName: "htCloverCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCloverCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.cloverPatchCloth()
        c.position = SCNVector3(p.x + 0.55, 0.04, p.z + 0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCloverBase(on root: SCNNode) {
        if root.childNode(withName: "htCloverBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCloverBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.cloverPatchBase()
        b.position = SCNVector3(p.x + 0.55, 0.01, p.z + 0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCloverShadow(on root: SCNNode) {
        if root.childNode(withName: "htCloverShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCloverShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.cloverPatchShadow()
        sh.position = SCNVector3(p.x + 0.55, 0.005, p.z + 0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCloverPatchMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
