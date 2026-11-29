import SceneKit
import UIKit

/// Soft HT SoftAspiciliaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAspiciliaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVgwBlooms(on: root)
        addVgwStems(on: root)
        addVgwLeaves(on: root)
        addVgwBees(on: root)
        addVgwDew(on: root)
        addVgwGrass(on: root)
        addVgwButterfly(on: root)
        addVgwStone(on: root)
        addVgwSoil(on: root)
        addVgwCloth(on: root)
        addVgwBase(on: root)
        addVgwShadow(on: root)
        polishSoftAspiciliaCrestMaterials(on: root)
    }

    private static func addVgwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVgwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVgwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAspiciliaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVgwStems(on root: SCNNode) {
        if root.childNode(withName: "htVgwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVgwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAspiciliaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVgwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVgwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVgwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAspiciliaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVgwBees(on root: SCNNode) {
        if root.childNode(withName: "htVgwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVgwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAspiciliaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVgwDew(on root: SCNNode) {
        if root.childNode(withName: "htVgwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVgwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAspiciliaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVgwGrass(on root: SCNNode) {
        if root.childNode(withName: "htVgwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVgwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAspiciliaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVgwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVgwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVgwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAspiciliaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVgwStone(on root: SCNNode) {
        if root.childNode(withName: "htVgwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVgwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAspiciliaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVgwSoil(on root: SCNNode) {
        if root.childNode(withName: "htVgwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVgwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAspiciliaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVgwCloth(on root: SCNNode) {
        if root.childNode(withName: "htVgwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVgwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAspiciliaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVgwBase(on root: SCNNode) {
        if root.childNode(withName: "htVgwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVgwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAspiciliaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVgwShadow(on root: SCNNode) {
        if root.childNode(withName: "htVgwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVgwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAspiciliaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAspiciliaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
