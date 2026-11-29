import SceneKit
import UIKit

/// Soft HT SoftBiopsyForcepsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBiopsyForcepsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHFBlooms(on: root)
        addGHFStems(on: root)
        addGHFLeaves(on: root)
        addGHFBees(on: root)
        addGHFDew(on: root)
        addGHFGrass(on: root)
        addGHFButterfly(on: root)
        addGHFStone(on: root)
        addGHFSoil(on: root)
        addGHFCloth(on: root)
        addGHFBase(on: root)
        addGHFShadow(on: root)
        polishSoftBiopsyForcepsMossCrestMaterials(on: root)
    }

    private static func addGHFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBiopsyForcepsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHFStems(on root: SCNNode) {
        if root.childNode(withName: "htGHFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBiopsyForcepsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBiopsyForcepsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHFBees(on root: SCNNode) {
        if root.childNode(withName: "htGHFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBiopsyForcepsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHFDew(on root: SCNNode) {
        if root.childNode(withName: "htGHFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBiopsyForcepsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBiopsyForcepsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBiopsyForcepsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHFStone(on root: SCNNode) {
        if root.childNode(withName: "htGHFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBiopsyForcepsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBiopsyForcepsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBiopsyForcepsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHFBase(on root: SCNNode) {
        if root.childNode(withName: "htGHFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBiopsyForcepsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBiopsyForcepsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBiopsyForcepsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
