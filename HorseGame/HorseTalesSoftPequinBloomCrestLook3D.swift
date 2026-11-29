import SceneKit
import UIKit

/// Soft HT SoftPequinBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPequinBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYssBlooms(on: root)
        addYssStems(on: root)
        addYssLeaves(on: root)
        addYssBees(on: root)
        addYssDew(on: root)
        addYssGrass(on: root)
        addYssButterfly(on: root)
        addYssStone(on: root)
        addYssSoil(on: root)
        addYssCloth(on: root)
        addYssBase(on: root)
        addYssShadow(on: root)
        polishSoftPequinBloomCrestMaterials(on: root)
    }

    private static func addYssBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYssBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYssBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPequinBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYssStems(on root: SCNNode) {
        if root.childNode(withName: "htYssStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYssStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPequinBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYssLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYssLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYssLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPequinBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYssBees(on root: SCNNode) {
        if root.childNode(withName: "htYssBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYssBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPequinBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYssDew(on root: SCNNode) {
        if root.childNode(withName: "htYssDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYssDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPequinBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYssGrass(on root: SCNNode) {
        if root.childNode(withName: "htYssGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYssGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPequinBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYssButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYssButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYssButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPequinBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYssStone(on root: SCNNode) {
        if root.childNode(withName: "htYssStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYssStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPequinBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYssSoil(on root: SCNNode) {
        if root.childNode(withName: "htYssSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYssSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPequinBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYssCloth(on root: SCNNode) {
        if root.childNode(withName: "htYssCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYssCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPequinBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYssBase(on root: SCNNode) {
        if root.childNode(withName: "htYssBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYssBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPequinBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYssShadow(on root: SCNNode) {
        if root.childNode(withName: "htYssShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYssShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPequinBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPequinBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
