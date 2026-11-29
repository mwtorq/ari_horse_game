import SceneKit
import UIKit

/// Soft HT SoftMotherOfPearlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMotherOfPearlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addByiBlooms(on: root)
        addByiStems(on: root)
        addByiLeaves(on: root)
        addByiBees(on: root)
        addByiDew(on: root)
        addByiGrass(on: root)
        addByiButterfly(on: root)
        addByiStone(on: root)
        addByiSoil(on: root)
        addByiCloth(on: root)
        addByiBase(on: root)
        addByiShadow(on: root)
        polishSoftMotherOfPearlMossCrestMaterials(on: root)
    }

    private static func addByiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htByiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMotherOfPearlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addByiStems(on root: SCNNode) {
        if root.childNode(withName: "htByiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMotherOfPearlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addByiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htByiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMotherOfPearlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addByiBees(on root: SCNNode) {
        if root.childNode(withName: "htByiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMotherOfPearlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addByiDew(on root: SCNNode) {
        if root.childNode(withName: "htByiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMotherOfPearlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addByiGrass(on root: SCNNode) {
        if root.childNode(withName: "htByiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMotherOfPearlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addByiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htByiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMotherOfPearlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addByiStone(on root: SCNNode) {
        if root.childNode(withName: "htByiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMotherOfPearlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addByiSoil(on root: SCNNode) {
        if root.childNode(withName: "htByiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMotherOfPearlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addByiCloth(on root: SCNNode) {
        if root.childNode(withName: "htByiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMotherOfPearlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addByiBase(on root: SCNNode) {
        if root.childNode(withName: "htByiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMotherOfPearlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addByiShadow(on root: SCNNode) {
        if root.childNode(withName: "htByiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htByiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMotherOfPearlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMotherOfPearlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
