import SceneKit
import UIKit

/// Soft HT SoftSquirreltailCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSquirreltailCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSqtBlooms(on: root)
        addSqtStems(on: root)
        addSqtLeaves(on: root)
        addSqtBees(on: root)
        addSqtDew(on: root)
        addSqtGrass(on: root)
        addSqtButterfly(on: root)
        addSqtStone(on: root)
        addSqtSoil(on: root)
        addSqtCloth(on: root)
        addSqtBase(on: root)
        addSqtShadow(on: root)
        polishSoftSquirreltailCrestMaterials(on: root)
    }

    private static func addSqtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSqtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqtBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSquirreltailCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqtStems(on root: SCNNode) {
        if root.childNode(withName: "htSqtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqtStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSquirreltailCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSqtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqtLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSquirreltailCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSqtBees(on root: SCNNode) {
        if root.childNode(withName: "htSqtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqtBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSquirreltailCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqtDew(on root: SCNNode) {
        if root.childNode(withName: "htSqtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqtDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSquirreltailCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSqtGrass(on root: SCNNode) {
        if root.childNode(withName: "htSqtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqtGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSquirreltailCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSqtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSqtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqtButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSquirreltailCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqtStone(on root: SCNNode) {
        if root.childNode(withName: "htSqtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqtStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSquirreltailCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqtSoil(on root: SCNNode) {
        if root.childNode(withName: "htSqtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqtSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSquirreltailCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqtCloth(on root: SCNNode) {
        if root.childNode(withName: "htSqtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqtCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSquirreltailCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqtBase(on root: SCNNode) {
        if root.childNode(withName: "htSqtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqtBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSquirreltailCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqtShadow(on root: SCNNode) {
        if root.childNode(withName: "htSqtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqtShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSquirreltailCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSquirreltailCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
