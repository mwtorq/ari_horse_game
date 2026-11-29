import SceneKit
import UIKit

/// Soft HT SoftSeepMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeepMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSefBlooms(on: root)
        addSefStems(on: root)
        addSefLeaves(on: root)
        addSefBees(on: root)
        addSefDew(on: root)
        addSefGrass(on: root)
        addSefButterfly(on: root)
        addSefStone(on: root)
        addSefSoil(on: root)
        addSefCloth(on: root)
        addSefBase(on: root)
        addSefShadow(on: root)
        polishSoftSeepMossCrestMaterials(on: root)
    }

    private static func addSefBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSefBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSefBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeepMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSefStems(on root: SCNNode) {
        if root.childNode(withName: "htSefStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSefStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeepMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSefLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSefLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSefLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeepMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSefBees(on root: SCNNode) {
        if root.childNode(withName: "htSefBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSefBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeepMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSefDew(on root: SCNNode) {
        if root.childNode(withName: "htSefDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSefDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeepMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSefGrass(on root: SCNNode) {
        if root.childNode(withName: "htSefGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSefGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeepMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSefButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSefButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSefButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeepMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSefStone(on root: SCNNode) {
        if root.childNode(withName: "htSefStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSefStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeepMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSefSoil(on root: SCNNode) {
        if root.childNode(withName: "htSefSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSefSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSeepMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSefCloth(on root: SCNNode) {
        if root.childNode(withName: "htSefCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSefCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSeepMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSefBase(on root: SCNNode) {
        if root.childNode(withName: "htSefBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSefBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSeepMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSefShadow(on root: SCNNode) {
        if root.childNode(withName: "htSefShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSefShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSeepMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeepMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
