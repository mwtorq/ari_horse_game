import SceneKit
import UIKit

/// Soft HT SoftOmeprazolePasteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOmeprazolePasteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHQBlooms(on: root)
        addGHQStems(on: root)
        addGHQLeaves(on: root)
        addGHQBees(on: root)
        addGHQDew(on: root)
        addGHQGrass(on: root)
        addGHQButterfly(on: root)
        addGHQStone(on: root)
        addGHQSoil(on: root)
        addGHQCloth(on: root)
        addGHQBase(on: root)
        addGHQShadow(on: root)
        polishSoftOmeprazolePasteMossCrestMaterials(on: root)
    }

    private static func addGHQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOmeprazolePasteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHQStems(on root: SCNNode) {
        if root.childNode(withName: "htGHQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOmeprazolePasteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOmeprazolePasteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHQBees(on root: SCNNode) {
        if root.childNode(withName: "htGHQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOmeprazolePasteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHQDew(on root: SCNNode) {
        if root.childNode(withName: "htGHQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOmeprazolePasteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOmeprazolePasteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOmeprazolePasteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHQStone(on root: SCNNode) {
        if root.childNode(withName: "htGHQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOmeprazolePasteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOmeprazolePasteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOmeprazolePasteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHQBase(on root: SCNNode) {
        if root.childNode(withName: "htGHQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOmeprazolePasteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOmeprazolePasteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOmeprazolePasteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
