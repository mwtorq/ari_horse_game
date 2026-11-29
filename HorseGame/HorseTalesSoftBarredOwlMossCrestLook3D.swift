import SceneKit
import UIKit

/// Soft HT SoftBarredOwlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarredOwlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKIBlooms(on: root)
        addBKIStems(on: root)
        addBKILeaves(on: root)
        addBKIBees(on: root)
        addBKIDew(on: root)
        addBKIGrass(on: root)
        addBKIButterfly(on: root)
        addBKIStone(on: root)
        addBKISoil(on: root)
        addBKICloth(on: root)
        addBKIBase(on: root)
        addBKIShadow(on: root)
        polishSoftBarredOwlMossCrestMaterials(on: root)
    }

    private static func addBKIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarredOwlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKIStems(on root: SCNNode) {
        if root.childNode(withName: "htBKIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarredOwlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarredOwlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKIBees(on root: SCNNode) {
        if root.childNode(withName: "htBKIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarredOwlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKIDew(on root: SCNNode) {
        if root.childNode(withName: "htBKIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarredOwlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarredOwlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarredOwlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKIStone(on root: SCNNode) {
        if root.childNode(withName: "htBKIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarredOwlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKISoil(on root: SCNNode) {
        if root.childNode(withName: "htBKISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarredOwlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKICloth(on root: SCNNode) {
        if root.childNode(withName: "htBKICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarredOwlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKIBase(on root: SCNNode) {
        if root.childNode(withName: "htBKIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarredOwlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarredOwlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarredOwlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
