import SceneKit
import UIKit

/// Soft HT SoftTeparyBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeparyBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACIBlooms(on: root)
        addACIStems(on: root)
        addACILeaves(on: root)
        addACIBees(on: root)
        addACIDew(on: root)
        addACIGrass(on: root)
        addACIButterfly(on: root)
        addACIStone(on: root)
        addACISoil(on: root)
        addACICloth(on: root)
        addACIBase(on: root)
        addACIShadow(on: root)
        polishSoftTeparyBeanMossCrestMaterials(on: root)
    }

    private static func addACIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACIBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeparyBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACIStems(on root: SCNNode) {
        if root.childNode(withName: "htACIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACIStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeparyBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACILeaves(on root: SCNNode) {
        if root.childNode(withName: "htACILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACILeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeparyBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACIBees(on root: SCNNode) {
        if root.childNode(withName: "htACIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACIBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeparyBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACIDew(on root: SCNNode) {
        if root.childNode(withName: "htACIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACIDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeparyBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACIGrass(on root: SCNNode) {
        if root.childNode(withName: "htACIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACIGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeparyBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACIButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeparyBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACIStone(on root: SCNNode) {
        if root.childNode(withName: "htACIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACIStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeparyBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACISoil(on root: SCNNode) {
        if root.childNode(withName: "htACISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACISoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTeparyBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACICloth(on root: SCNNode) {
        if root.childNode(withName: "htACICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACICloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTeparyBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACIBase(on root: SCNNode) {
        if root.childNode(withName: "htACIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACIBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTeparyBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACIShadow(on root: SCNNode) {
        if root.childNode(withName: "htACIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACIShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTeparyBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeparyBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
