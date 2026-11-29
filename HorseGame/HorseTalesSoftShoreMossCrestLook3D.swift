import SceneKit
import UIKit

/// Soft HT SoftShoreMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShoreMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBciBlooms(on: root)
        addBciStems(on: root)
        addBciLeaves(on: root)
        addBciBees(on: root)
        addBciDew(on: root)
        addBciGrass(on: root)
        addBciButterfly(on: root)
        addBciStone(on: root)
        addBciSoil(on: root)
        addBciCloth(on: root)
        addBciBase(on: root)
        addBciShadow(on: root)
        polishSoftShoreMossCrestMaterials(on: root)
    }

    private static func addBciBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBciBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBciBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softShoreMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBciStems(on root: SCNNode) {
        if root.childNode(withName: "htBciStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBciStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softShoreMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBciLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBciLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBciLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softShoreMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBciBees(on root: SCNNode) {
        if root.childNode(withName: "htBciBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBciBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softShoreMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBciDew(on root: SCNNode) {
        if root.childNode(withName: "htBciDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBciDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softShoreMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBciGrass(on root: SCNNode) {
        if root.childNode(withName: "htBciGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBciGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softShoreMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBciButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBciButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBciButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softShoreMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBciStone(on root: SCNNode) {
        if root.childNode(withName: "htBciStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBciStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softShoreMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBciSoil(on root: SCNNode) {
        if root.childNode(withName: "htBciSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBciSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShoreMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBciCloth(on root: SCNNode) {
        if root.childNode(withName: "htBciCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBciCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShoreMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBciBase(on root: SCNNode) {
        if root.childNode(withName: "htBciBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBciBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShoreMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBciShadow(on root: SCNNode) {
        if root.childNode(withName: "htBciShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBciShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShoreMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShoreMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
