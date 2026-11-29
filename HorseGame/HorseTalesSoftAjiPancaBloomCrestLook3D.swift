import SceneKit
import UIKit

/// Soft HT SoftAjiPancaBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAjiPancaBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBsvBlooms(on: root)
        addBsvStems(on: root)
        addBsvLeaves(on: root)
        addBsvBees(on: root)
        addBsvDew(on: root)
        addBsvGrass(on: root)
        addBsvButterfly(on: root)
        addBsvStone(on: root)
        addBsvSoil(on: root)
        addBsvCloth(on: root)
        addBsvBase(on: root)
        addBsvShadow(on: root)
        polishSoftAjiPancaBloomCrestMaterials(on: root)
    }

    private static func addBsvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBsvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsvBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAjiPancaBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsvStems(on root: SCNNode) {
        if root.childNode(withName: "htBsvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsvStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAjiPancaBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBsvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBsvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsvLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAjiPancaBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBsvBees(on root: SCNNode) {
        if root.childNode(withName: "htBsvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsvBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAjiPancaBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsvDew(on root: SCNNode) {
        if root.childNode(withName: "htBsvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsvDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAjiPancaBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBsvGrass(on root: SCNNode) {
        if root.childNode(withName: "htBsvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsvGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAjiPancaBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBsvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBsvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsvButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAjiPancaBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsvStone(on root: SCNNode) {
        if root.childNode(withName: "htBsvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsvStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAjiPancaBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBsvSoil(on root: SCNNode) {
        if root.childNode(withName: "htBsvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsvSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAjiPancaBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsvCloth(on root: SCNNode) {
        if root.childNode(withName: "htBsvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsvCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAjiPancaBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsvBase(on root: SCNNode) {
        if root.childNode(withName: "htBsvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsvBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAjiPancaBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsvShadow(on root: SCNNode) {
        if root.childNode(withName: "htBsvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsvShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAjiPancaBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAjiPancaBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
