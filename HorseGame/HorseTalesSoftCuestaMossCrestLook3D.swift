import SceneKit
import UIKit

/// Soft HT SoftCuestaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCuestaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYyeBlooms(on: root)
        addYyeStems(on: root)
        addYyeLeaves(on: root)
        addYyeBees(on: root)
        addYyeDew(on: root)
        addYyeGrass(on: root)
        addYyeButterfly(on: root)
        addYyeStone(on: root)
        addYyeSoil(on: root)
        addYyeCloth(on: root)
        addYyeBase(on: root)
        addYyeShadow(on: root)
        polishSoftCuestaMossCrestMaterials(on: root)
    }

    private static func addYyeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYyeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyeBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCuestaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYyeStems(on root: SCNNode) {
        if root.childNode(withName: "htYyeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyeStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCuestaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYyeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYyeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyeLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCuestaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYyeBees(on root: SCNNode) {
        if root.childNode(withName: "htYyeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyeBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCuestaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYyeDew(on root: SCNNode) {
        if root.childNode(withName: "htYyeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyeDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCuestaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYyeGrass(on root: SCNNode) {
        if root.childNode(withName: "htYyeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyeGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCuestaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYyeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYyeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyeButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCuestaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYyeStone(on root: SCNNode) {
        if root.childNode(withName: "htYyeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyeStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCuestaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYyeSoil(on root: SCNNode) {
        if root.childNode(withName: "htYyeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyeSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCuestaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYyeCloth(on root: SCNNode) {
        if root.childNode(withName: "htYyeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyeCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCuestaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYyeBase(on root: SCNNode) {
        if root.childNode(withName: "htYyeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyeBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCuestaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYyeShadow(on root: SCNNode) {
        if root.childNode(withName: "htYyeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyeShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCuestaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCuestaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
