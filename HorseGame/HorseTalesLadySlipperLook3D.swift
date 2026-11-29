import SceneKit
import UIKit

/// Soft HT LadySlipper accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesLadySlipperLook3D {

    static func applyAll(on root: SCNNode) {
        addLdsBlooms(on: root)
        addLdsStems(on: root)
        addLdsLeaves(on: root)
        addLdsBees(on: root)
        addLdsDew(on: root)
        addLdsGrass(on: root)
        addLdsButterfly(on: root)
        addLdsStone(on: root)
        addLdsSoil(on: root)
        addLdsCloth(on: root)
        addLdsBase(on: root)
        addLdsShadow(on: root)
        polishLadySlipperMaterials(on: root)
    }

    private static func addLdsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLdsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdsBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.ladySlipperBloom(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.15, p.z + 0.45 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLdsStems(on root: SCNNode) {
        if root.childNode(withName: "htLdsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdsStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.ladySlipperStem(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.08, p.z + 0.45 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLdsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLdsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdsLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.ladySlipperLeaf(index: i)
            l.position = SCNVector3(p.x + 0.45 + Float(i) * 0.12, 0.18, p.z + 0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLdsBees(on root: SCNNode) {
        if root.childNode(withName: "htLdsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdsBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.ladySlipperBee(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.25, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLdsDew(on root: SCNNode) {
        if root.childNode(withName: "htLdsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdsDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.ladySlipperDew(index: i)
            d.position = SCNVector3(p.x + 0.55 + Float(i) * 0.08, 0.09, p.z + 0.5)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLdsGrass(on root: SCNNode) {
        if root.childNode(withName: "htLdsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdsGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.ladySlipperGrass(index: i)
            g.position = SCNVector3(p.x + 0.4 + Float(i) * 0.1, 0.17, p.z + 0.35)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLdsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLdsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdsButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.ladySlipperButterfly(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i) * 0.2, 0.31, p.z + 0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLdsStone(on root: SCNNode) {
        if root.childNode(withName: "htLdsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdsStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.ladySlipperStone(index: i)
            st.position = SCNVector3(p.x + 0.35 + Float(i) * 0.18, 0.05, p.z + 0.6)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLdsSoil(on root: SCNNode) {
        if root.childNode(withName: "htLdsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdsSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.ladySlipperSoil()
        so.position = SCNVector3(p.x + 0.65, 0.03, p.z + 0.5)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addLdsCloth(on root: SCNNode) {
        if root.childNode(withName: "htLdsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdsCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.ladySlipperCloth()
        c.position = SCNVector3(p.x + 0.65, 0.04, p.z + 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addLdsBase(on root: SCNNode) {
        if root.childNode(withName: "htLdsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdsBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.ladySlipperBase()
        b.position = SCNVector3(p.x + 0.65, 0.01, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addLdsShadow(on root: SCNNode) {
        if root.childNode(withName: "htLdsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLdsShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.ladySlipperShadow()
        sh.position = SCNVector3(p.x + 0.65, 0.005, p.z + 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishLadySlipperMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
