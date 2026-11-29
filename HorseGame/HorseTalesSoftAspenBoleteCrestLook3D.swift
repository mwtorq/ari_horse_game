import SceneKit
import UIKit

/// Soft HT SoftAspenBoleteCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAspenBoleteCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAsqBlooms(on: root)
        addAsqStems(on: root)
        addAsqLeaves(on: root)
        addAsqBees(on: root)
        addAsqDew(on: root)
        addAsqGrass(on: root)
        addAsqButterfly(on: root)
        addAsqStone(on: root)
        addAsqSoil(on: root)
        addAsqCloth(on: root)
        addAsqBase(on: root)
        addAsqShadow(on: root)
        polishSoftAspenBoleteCrestMaterials(on: root)
    }

    private static func addAsqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAsqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsqBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAspenBoleteCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsqStems(on root: SCNNode) {
        if root.childNode(withName: "htAsqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsqStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAspenBoleteCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAsqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAsqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsqLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAspenBoleteCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAsqBees(on root: SCNNode) {
        if root.childNode(withName: "htAsqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsqBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAspenBoleteCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsqDew(on root: SCNNode) {
        if root.childNode(withName: "htAsqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsqDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAspenBoleteCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAsqGrass(on root: SCNNode) {
        if root.childNode(withName: "htAsqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsqGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAspenBoleteCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAsqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAsqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsqButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAspenBoleteCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsqStone(on root: SCNNode) {
        if root.childNode(withName: "htAsqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsqStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAspenBoleteCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAsqSoil(on root: SCNNode) {
        if root.childNode(withName: "htAsqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsqSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAspenBoleteCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsqCloth(on root: SCNNode) {
        if root.childNode(withName: "htAsqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsqCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAspenBoleteCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsqBase(on root: SCNNode) {
        if root.childNode(withName: "htAsqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsqBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAspenBoleteCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsqShadow(on root: SCNNode) {
        if root.childNode(withName: "htAsqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsqShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAspenBoleteCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAspenBoleteCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
