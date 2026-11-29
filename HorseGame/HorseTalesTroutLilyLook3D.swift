import SceneKit
import Foundation
import UIKit

/// Soft HT TroutLily accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesTroutLilyLook3D {

    static func applyAll(on root: SCNNode) {
        addTlyBlooms(on: root)
        addTlyStems(on: root)
        addTlyLeaves(on: root)
        addTlyBees(on: root)
        addTlyDew(on: root)
        addTlyGrass(on: root)
        addTlyButterfly(on: root)
        addTlyStone(on: root)
        addTlySoil(on: root)
        addTlyCloth(on: root)
        addTlyBase(on: root)
        addTlyShadow(on: root)
        addTlyPetals(on: root)
        addTlyBuds(on: root)
        addTlyMulch(on: root)
        addTlyMoss(on: root)
        addTlyRing(on: root)
        polishTroutLilyMaterials(on: root)
    }

    private static func addTlyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTlyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlyBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.troutLilyBloom(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i % 4) * 0.12, 0.1, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTlyStems(on root: SCNNode) {
        if root.childNode(withName: "htTlyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlyStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.troutLilyStem(index: i)
            st.position = SCNVector3(p.x + 0.75 + Float(i % 4) * 0.12, 0.05, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTlyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTlyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlyLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.troutLilyLeaf(index: i)
            l.position = SCNVector3(p.x + 0.7 + Float(i) * 0.12, 0.13, p.z + -0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTlyBees(on root: SCNNode) {
        if root.childNode(withName: "htTlyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlyBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.troutLilyBee(index: i)
            b.position = SCNVector3(p.x + 0.85 + Float(i) * 0.12, 0.18, p.z + -0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTlyDew(on root: SCNNode) {
        if root.childNode(withName: "htTlyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlyDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.troutLilyDew(index: i)
            d.position = SCNVector3(p.x + 0.8 + Float(i) * 0.08, 0.06, p.z + -0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTlyGrass(on root: SCNNode) {
        if root.childNode(withName: "htTlyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlyGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.troutLilyGrass(index: i)
            g.position = SCNVector3(p.x + 0.65 + Float(i) * 0.1, 0.12, p.z + -0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTlyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTlyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlyButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.troutLilyButterfly(index: i)
            b.position = SCNVector3(p.x + 0.9 + Float(i) * 0.2, 0.24, p.z + -0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTlyStone(on root: SCNNode) {
        if root.childNode(withName: "htTlyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlyStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.troutLilyStone(index: i)
            st.position = SCNVector3(p.x + 0.6 + Float(i) * 0.18, 0.05, p.z + -0.35)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTlySoil(on root: SCNNode) {
        if root.childNode(withName: "htTlySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlySoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.troutLilySoil()
        so.position = SCNVector3(p.x + 0.9, 0.03, p.z + -0.45)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addTlyCloth(on root: SCNNode) {
        if root.childNode(withName: "htTlyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlyCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.troutLilyCloth()
        c.position = SCNVector3(p.x + 0.9, 0.04, p.z + -0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addTlyBase(on root: SCNNode) {
        if root.childNode(withName: "htTlyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlyBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.troutLilyBase()
        b.position = SCNVector3(p.x + 0.9, 0.01, p.z + -0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addTlyShadow(on root: SCNNode) {
        if root.childNode(withName: "htTlyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlyShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.troutLilyShadow()
        sh.position = SCNVector3(p.x + 0.9, 0.005, p.z + -0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func addTlyPetals(on root: SCNNode) {
        if root.childNode(withName: "htTlyPetals", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlyPetals"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<10 {
            let petal = GeometryKit3D.troutLilyBloom(index: i + 20)
            petal.position = SCNVector3(p.x + 0.95 + Float(i % 5) * 0.09, 0.11, p.z + -0.7 + Float(i / 5) * 0.09)
            petal.scale = SCNVector3(0.7, 0.7, 0.7)
            group.addChildNode(petal)
        }
        root.addChildNode(group)
    }
    private static func addTlyBuds(on root: SCNNode) {
        if root.childNode(withName: "htTlyBuds", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlyBuds"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let bud = GeometryKit3D.troutLilyBee(index: i + 10)
            bud.position = SCNVector3(p.x + 0.55 + Float(i % 4) * 0.1, 0.09, p.z + -0.25 + Float(i / 4) * 0.1)
            group.addChildNode(bud)
        }
        root.addChildNode(group)
    }
    private static func addTlyMulch(on root: SCNNode) {
        if root.childNode(withName: "htTlyMulch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlyMulch"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<6 {
            let m = GeometryKit3D.troutLilyStone(index: i + 10)
            m.position = SCNVector3(p.x + 1.05 + Float(i % 3) * 0.12, 0.04, p.z + -0.2 + Float(i / 3) * 0.12)
            m.scale = SCNVector3(0.8, 0.5, 0.8)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }
    private static func addTlyMoss(on root: SCNNode) {
        if root.childNode(withName: "htTlyMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlyMoss"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<7 {
            let m = GeometryKit3D.troutLilyLeaf(index: i + 10)
            m.position = SCNVector3(p.x + 0.45 + Float(i) * 0.08, 0.03, p.z + -0.8)
            m.scale = SCNVector3(0.9, 0.4, 0.9)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }
    private static func addTlyRing(on root: SCNNode) {
        if root.childNode(withName: "htTlyRing", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTlyRing"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<12 {
            let ang = Float(i) * 0.5236
            let r: Float = 0.35
            let node = GeometryKit3D.troutLilyDew(index: i + 20)
            node.position = SCNVector3(p.x + 0.75 + cos(ang) * r, 0.06, p.z + -0.5 + sin(ang) * r)
            group.addChildNode(node)
        }
        root.addChildNode(group)
    }
    private static func polishTroutLilyMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
