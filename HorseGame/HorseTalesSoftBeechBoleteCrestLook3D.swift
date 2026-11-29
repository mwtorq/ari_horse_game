import SceneKit
import UIKit

/// Soft HT SoftBeechBoleteCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeechBoleteCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBegBlooms(on: root)
        addBegStems(on: root)
        addBegLeaves(on: root)
        addBegBees(on: root)
        addBegDew(on: root)
        addBegGrass(on: root)
        addBegButterfly(on: root)
        addBegStone(on: root)
        addBegSoil(on: root)
        addBegCloth(on: root)
        addBegBase(on: root)
        addBegShadow(on: root)
        polishSoftBeechBoleteCrestMaterials(on: root)
    }

    private static func addBegBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBegBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBegBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeechBoleteCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBegStems(on root: SCNNode) {
        if root.childNode(withName: "htBegStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBegStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeechBoleteCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBegLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBegLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBegLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeechBoleteCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBegBees(on root: SCNNode) {
        if root.childNode(withName: "htBegBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBegBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeechBoleteCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBegDew(on root: SCNNode) {
        if root.childNode(withName: "htBegDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBegDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeechBoleteCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBegGrass(on root: SCNNode) {
        if root.childNode(withName: "htBegGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBegGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeechBoleteCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBegButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBegButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBegButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeechBoleteCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBegStone(on root: SCNNode) {
        if root.childNode(withName: "htBegStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBegStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeechBoleteCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBegSoil(on root: SCNNode) {
        if root.childNode(withName: "htBegSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBegSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeechBoleteCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBegCloth(on root: SCNNode) {
        if root.childNode(withName: "htBegCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBegCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeechBoleteCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBegBase(on root: SCNNode) {
        if root.childNode(withName: "htBegBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBegBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeechBoleteCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBegShadow(on root: SCNNode) {
        if root.childNode(withName: "htBegShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBegShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeechBoleteCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeechBoleteCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
