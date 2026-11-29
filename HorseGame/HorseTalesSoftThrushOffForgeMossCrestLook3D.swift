import SceneKit
import UIKit

/// Soft HT SoftThrushOffForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThrushOffForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFAXBlooms(on: root)
        addFAXStems(on: root)
        addFAXLeaves(on: root)
        addFAXBees(on: root)
        addFAXDew(on: root)
        addFAXGrass(on: root)
        addFAXButterfly(on: root)
        addFAXStone(on: root)
        addFAXSoil(on: root)
        addFAXCloth(on: root)
        addFAXBase(on: root)
        addFAXShadow(on: root)
        polishSoftThrushOffForgeMossCrestMaterials(on: root)
    }

    private static func addFAXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFAXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softThrushOffForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAXStems(on root: SCNNode) {
        if root.childNode(withName: "htFAXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softThrushOffForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFAXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softThrushOffForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFAXBees(on root: SCNNode) {
        if root.childNode(withName: "htFAXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softThrushOffForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAXDew(on root: SCNNode) {
        if root.childNode(withName: "htFAXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softThrushOffForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFAXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFAXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softThrushOffForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFAXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFAXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softThrushOffForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAXStone(on root: SCNNode) {
        if root.childNode(withName: "htFAXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softThrushOffForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFAXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThrushOffForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFAXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThrushOffForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAXBase(on root: SCNNode) {
        if root.childNode(withName: "htFAXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThrushOffForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFAXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThrushOffForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThrushOffForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
