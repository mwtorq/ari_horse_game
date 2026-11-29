import SceneKit
import UIKit

/// Soft HT CrocusRing accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCrocusRingLook3D {

    static func applyAll(on root: SCNNode) {
        addCrkBlooms(on: root)
        addCrkStems(on: root)
        addCrkLeaves(on: root)
        addCrkBees(on: root)
        addCrkDew(on: root)
        addCrkGrass(on: root)
        addCrkButterfly(on: root)
        addCrkStone(on: root)
        addCrkSoil(on: root)
        addCrkCloth(on: root)
        addCrkBase(on: root)
        addCrkShadow(on: root)
        polishCrocusRingMaterials(on: root)
    }

    private static func addCrkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCrkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrkBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.crocusRingBloom(index: i)
            b.position = SCNVector3(p.x + 0.35 + Float(i % 4) * 0.12, 0.08, p.z + 0.45 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrkStems(on root: SCNNode) {
        if root.childNode(withName: "htCrkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrkStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.crocusRingStem(index: i)
            st.position = SCNVector3(p.x + 0.35 + Float(i % 4) * 0.12, 0.04, p.z + 0.45 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCrkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrkLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.crocusRingLeaf(index: i)
            l.position = SCNVector3(p.x + 0.3 + Float(i) * 0.12, 0.11, p.z + 0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCrkBees(on root: SCNNode) {
        if root.childNode(withName: "htCrkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrkBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.crocusRingBee(index: i)
            b.position = SCNVector3(p.x + 0.44999999999999996 + Float(i) * 0.12, 0.16, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrkDew(on root: SCNNode) {
        if root.childNode(withName: "htCrkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrkDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.crocusRingDew(index: i)
            d.position = SCNVector3(p.x + 0.39999999999999997 + Float(i) * 0.08, 0.05, p.z + 0.5)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCrkGrass(on root: SCNNode) {
        if root.childNode(withName: "htCrkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrkGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.crocusRingGrass(index: i)
            g.position = SCNVector3(p.x + 0.24999999999999997 + Float(i) * 0.1, 0.1, p.z + 0.35)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCrkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCrkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrkButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.crocusRingButterfly(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i) * 0.2, 0.22, p.z + 0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrkStone(on root: SCNNode) {
        if root.childNode(withName: "htCrkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrkStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.crocusRingStone(index: i)
            st.position = SCNVector3(p.x + 0.19999999999999998 + Float(i) * 0.18, 0.05, p.z + 0.6)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrkSoil(on root: SCNNode) {
        if root.childNode(withName: "htCrkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrkSoil"
        let p = WorldCoords3D.place(.lawn)
        let so = GeometryKit3D.crocusRingSoil()
        so.position = SCNVector3(p.x + 0.5, 0.03, p.z + 0.5)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addCrkCloth(on root: SCNNode) {
        if root.childNode(withName: "htCrkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrkCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.crocusRingCloth()
        c.position = SCNVector3(p.x + 0.5, 0.04, p.z + 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCrkBase(on root: SCNNode) {
        if root.childNode(withName: "htCrkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrkBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.crocusRingBase()
        b.position = SCNVector3(p.x + 0.5, 0.01, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCrkShadow(on root: SCNNode) {
        if root.childNode(withName: "htCrkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrkShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.crocusRingShadow()
        sh.position = SCNVector3(p.x + 0.5, 0.005, p.z + 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCrocusRingMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
