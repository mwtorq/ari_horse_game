import SceneKit
import UIKit

/// Soft HT SoftBeanPoleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeanPoleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPwjBlooms(on: root)
        addPwjStems(on: root)
        addPwjLeaves(on: root)
        addPwjBees(on: root)
        addPwjDew(on: root)
        addPwjGrass(on: root)
        addPwjButterfly(on: root)
        addPwjStone(on: root)
        addPwjSoil(on: root)
        addPwjCloth(on: root)
        addPwjBase(on: root)
        addPwjShadow(on: root)
        polishSoftBeanPoleMossCrestMaterials(on: root)
    }

    private static func addPwjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPwjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwjBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeanPoleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPwjStems(on root: SCNNode) {
        if root.childNode(withName: "htPwjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwjStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeanPoleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPwjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPwjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwjLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeanPoleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPwjBees(on root: SCNNode) {
        if root.childNode(withName: "htPwjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwjBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeanPoleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPwjDew(on root: SCNNode) {
        if root.childNode(withName: "htPwjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwjDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeanPoleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPwjGrass(on root: SCNNode) {
        if root.childNode(withName: "htPwjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwjGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeanPoleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPwjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPwjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwjButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeanPoleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPwjStone(on root: SCNNode) {
        if root.childNode(withName: "htPwjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwjStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeanPoleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPwjSoil(on root: SCNNode) {
        if root.childNode(withName: "htPwjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwjSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBeanPoleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPwjCloth(on root: SCNNode) {
        if root.childNode(withName: "htPwjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwjCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBeanPoleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPwjBase(on root: SCNNode) {
        if root.childNode(withName: "htPwjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwjBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBeanPoleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPwjShadow(on root: SCNNode) {
        if root.childNode(withName: "htPwjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwjShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBeanPoleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeanPoleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
