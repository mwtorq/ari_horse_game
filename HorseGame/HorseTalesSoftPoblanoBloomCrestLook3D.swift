import SceneKit
import UIKit

/// Soft HT SoftPoblanoBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoblanoBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPmmBlooms(on: root)
        addPmmStems(on: root)
        addPmmLeaves(on: root)
        addPmmBees(on: root)
        addPmmDew(on: root)
        addPmmGrass(on: root)
        addPmmButterfly(on: root)
        addPmmStone(on: root)
        addPmmSoil(on: root)
        addPmmCloth(on: root)
        addPmmBase(on: root)
        addPmmShadow(on: root)
        polishSoftPoblanoBloomCrestMaterials(on: root)
    }

    private static func addPmmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPmmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmmBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoblanoBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPmmStems(on root: SCNNode) {
        if root.childNode(withName: "htPmmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmmStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoblanoBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPmmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPmmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmmLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoblanoBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPmmBees(on root: SCNNode) {
        if root.childNode(withName: "htPmmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmmBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoblanoBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPmmDew(on root: SCNNode) {
        if root.childNode(withName: "htPmmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmmDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoblanoBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPmmGrass(on root: SCNNode) {
        if root.childNode(withName: "htPmmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmmGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoblanoBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPmmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPmmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmmButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoblanoBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPmmStone(on root: SCNNode) {
        if root.childNode(withName: "htPmmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmmStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoblanoBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPmmSoil(on root: SCNNode) {
        if root.childNode(withName: "htPmmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmmSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPoblanoBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPmmCloth(on root: SCNNode) {
        if root.childNode(withName: "htPmmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmmCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPoblanoBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPmmBase(on root: SCNNode) {
        if root.childNode(withName: "htPmmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmmBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPoblanoBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPmmShadow(on root: SCNNode) {
        if root.childNode(withName: "htPmmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmmShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPoblanoBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoblanoBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
