import SceneKit
import UIKit

/// Soft HT SoftFieldMouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFieldMouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAfpBlooms(on: root)
        addAfpStems(on: root)
        addAfpLeaves(on: root)
        addAfpBees(on: root)
        addAfpDew(on: root)
        addAfpGrass(on: root)
        addAfpButterfly(on: root)
        addAfpStone(on: root)
        addAfpSoil(on: root)
        addAfpCloth(on: root)
        addAfpBase(on: root)
        addAfpShadow(on: root)
        polishSoftFieldMouseMossCrestMaterials(on: root)
    }

    private static func addAfpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAfpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAfpBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFieldMouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAfpStems(on root: SCNNode) {
        if root.childNode(withName: "htAfpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAfpStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFieldMouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAfpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAfpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAfpLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFieldMouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAfpBees(on root: SCNNode) {
        if root.childNode(withName: "htAfpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAfpBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFieldMouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAfpDew(on root: SCNNode) {
        if root.childNode(withName: "htAfpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAfpDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFieldMouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAfpGrass(on root: SCNNode) {
        if root.childNode(withName: "htAfpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAfpGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFieldMouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAfpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAfpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAfpButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFieldMouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAfpStone(on root: SCNNode) {
        if root.childNode(withName: "htAfpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAfpStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFieldMouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAfpSoil(on root: SCNNode) {
        if root.childNode(withName: "htAfpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAfpSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFieldMouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAfpCloth(on root: SCNNode) {
        if root.childNode(withName: "htAfpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAfpCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFieldMouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAfpBase(on root: SCNNode) {
        if root.childNode(withName: "htAfpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAfpBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFieldMouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAfpShadow(on root: SCNNode) {
        if root.childNode(withName: "htAfpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAfpShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFieldMouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFieldMouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
