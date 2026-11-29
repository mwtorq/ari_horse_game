import SceneKit
import UIKit

/// Soft HT SoftPeridotiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeridotiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQwiBlooms(on: root)
        addQwiStems(on: root)
        addQwiLeaves(on: root)
        addQwiBees(on: root)
        addQwiDew(on: root)
        addQwiGrass(on: root)
        addQwiButterfly(on: root)
        addQwiStone(on: root)
        addQwiSoil(on: root)
        addQwiCloth(on: root)
        addQwiBase(on: root)
        addQwiShadow(on: root)
        polishSoftPeridotiteMossCrestMaterials(on: root)
    }

    private static func addQwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeridotiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQwiStems(on root: SCNNode) {
        if root.childNode(withName: "htQwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeridotiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeridotiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQwiBees(on root: SCNNode) {
        if root.childNode(withName: "htQwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeridotiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQwiDew(on root: SCNNode) {
        if root.childNode(withName: "htQwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeridotiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htQwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeridotiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeridotiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQwiStone(on root: SCNNode) {
        if root.childNode(withName: "htQwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeridotiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htQwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeridotiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htQwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeridotiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQwiBase(on root: SCNNode) {
        if root.childNode(withName: "htQwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeridotiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htQwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeridotiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeridotiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
