import SceneKit
import UIKit

/// Soft HT SoftPhonoliteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPhonoliteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZwiBlooms(on: root)
        addZwiStems(on: root)
        addZwiLeaves(on: root)
        addZwiBees(on: root)
        addZwiDew(on: root)
        addZwiGrass(on: root)
        addZwiButterfly(on: root)
        addZwiStone(on: root)
        addZwiSoil(on: root)
        addZwiCloth(on: root)
        addZwiBase(on: root)
        addZwiShadow(on: root)
        polishSoftPhonoliteMossCrestMaterials(on: root)
    }

    private static func addZwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZwiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPhonoliteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZwiStems(on root: SCNNode) {
        if root.childNode(withName: "htZwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZwiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPhonoliteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZwiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPhonoliteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZwiBees(on root: SCNNode) {
        if root.childNode(withName: "htZwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZwiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPhonoliteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZwiDew(on root: SCNNode) {
        if root.childNode(withName: "htZwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZwiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPhonoliteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htZwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZwiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPhonoliteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZwiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPhonoliteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZwiStone(on root: SCNNode) {
        if root.childNode(withName: "htZwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZwiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPhonoliteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htZwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZwiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPhonoliteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htZwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZwiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPhonoliteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZwiBase(on root: SCNNode) {
        if root.childNode(withName: "htZwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZwiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPhonoliteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htZwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZwiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPhonoliteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPhonoliteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
