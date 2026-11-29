import SceneKit
import UIKit

/// Soft HT SoftPhoebeLedgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPhoebeLedgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKXBlooms(on: root)
        addBKXStems(on: root)
        addBKXLeaves(on: root)
        addBKXBees(on: root)
        addBKXDew(on: root)
        addBKXGrass(on: root)
        addBKXButterfly(on: root)
        addBKXStone(on: root)
        addBKXSoil(on: root)
        addBKXCloth(on: root)
        addBKXBase(on: root)
        addBKXShadow(on: root)
        polishSoftPhoebeLedgeMossCrestMaterials(on: root)
    }

    private static func addBKXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPhoebeLedgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKXStems(on root: SCNNode) {
        if root.childNode(withName: "htBKXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPhoebeLedgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPhoebeLedgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKXBees(on root: SCNNode) {
        if root.childNode(withName: "htBKXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPhoebeLedgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKXDew(on root: SCNNode) {
        if root.childNode(withName: "htBKXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPhoebeLedgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPhoebeLedgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPhoebeLedgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKXStone(on root: SCNNode) {
        if root.childNode(withName: "htBKXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPhoebeLedgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPhoebeLedgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPhoebeLedgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKXBase(on root: SCNNode) {
        if root.childNode(withName: "htBKXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPhoebeLedgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPhoebeLedgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPhoebeLedgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
