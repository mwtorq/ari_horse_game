import SceneKit
import UIKit

/// Soft HT SoftBayBoleteCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBayBoleteCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBbaBlooms(on: root)
        addBbaStems(on: root)
        addBbaLeaves(on: root)
        addBbaBees(on: root)
        addBbaDew(on: root)
        addBbaGrass(on: root)
        addBbaButterfly(on: root)
        addBbaStone(on: root)
        addBbaSoil(on: root)
        addBbaCloth(on: root)
        addBbaBase(on: root)
        addBbaShadow(on: root)
        polishSoftBayBoleteCrestMaterials(on: root)
    }

    private static func addBbaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBbaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbaBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBayBoleteCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbaStems(on root: SCNNode) {
        if root.childNode(withName: "htBbaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbaStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBayBoleteCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBbaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbaLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBayBoleteCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBbaBees(on root: SCNNode) {
        if root.childNode(withName: "htBbaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbaBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBayBoleteCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbaDew(on root: SCNNode) {
        if root.childNode(withName: "htBbaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbaDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBayBoleteCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBbaGrass(on root: SCNNode) {
        if root.childNode(withName: "htBbaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbaGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBayBoleteCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBbaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBbaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbaButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBayBoleteCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbaStone(on root: SCNNode) {
        if root.childNode(withName: "htBbaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbaStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBayBoleteCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbaSoil(on root: SCNNode) {
        if root.childNode(withName: "htBbaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbaSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBayBoleteCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbaCloth(on root: SCNNode) {
        if root.childNode(withName: "htBbaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbaCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBayBoleteCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbaBase(on root: SCNNode) {
        if root.childNode(withName: "htBbaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbaBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBayBoleteCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbaShadow(on root: SCNNode) {
        if root.childNode(withName: "htBbaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbaShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBayBoleteCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBayBoleteCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
