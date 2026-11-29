import SceneKit
import UIKit

/// Soft HT SoftPeppercornCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeppercornCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPpeBlooms(on: root)
        addPpeStems(on: root)
        addPpeLeaves(on: root)
        addPpeBees(on: root)
        addPpeDew(on: root)
        addPpeGrass(on: root)
        addPpeButterfly(on: root)
        addPpeStone(on: root)
        addPpeSoil(on: root)
        addPpeCloth(on: root)
        addPpeBase(on: root)
        addPpeShadow(on: root)
        polishSoftPeppercornCrestMaterials(on: root)
    }

    private static func addPpeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPpeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpeBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeppercornCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpeStems(on root: SCNNode) {
        if root.childNode(withName: "htPpeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpeStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeppercornCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPpeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpeLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeppercornCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPpeBees(on root: SCNNode) {
        if root.childNode(withName: "htPpeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpeBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeppercornCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpeDew(on root: SCNNode) {
        if root.childNode(withName: "htPpeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpeDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeppercornCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPpeGrass(on root: SCNNode) {
        if root.childNode(withName: "htPpeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpeGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeppercornCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPpeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPpeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpeButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeppercornCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpeStone(on root: SCNNode) {
        if root.childNode(withName: "htPpeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpeStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeppercornCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpeSoil(on root: SCNNode) {
        if root.childNode(withName: "htPpeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpeSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeppercornCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpeCloth(on root: SCNNode) {
        if root.childNode(withName: "htPpeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpeCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeppercornCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpeBase(on root: SCNNode) {
        if root.childNode(withName: "htPpeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpeBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeppercornCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpeShadow(on root: SCNNode) {
        if root.childNode(withName: "htPpeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpeShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPeppercornCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeppercornCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
