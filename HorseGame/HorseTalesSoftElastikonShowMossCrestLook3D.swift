import SceneKit
import UIKit

/// Soft HT SoftElastikonShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElastikonShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGACBlooms(on: root)
        addGACStems(on: root)
        addGACLeaves(on: root)
        addGACBees(on: root)
        addGACDew(on: root)
        addGACGrass(on: root)
        addGACButterfly(on: root)
        addGACStone(on: root)
        addGACSoil(on: root)
        addGACCloth(on: root)
        addGACBase(on: root)
        addGACShadow(on: root)
        polishSoftElastikonShowMossCrestMaterials(on: root)
    }

    private static func addGACBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGACBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGACBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softElastikonShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGACStems(on root: SCNNode) {
        if root.childNode(withName: "htGACStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGACStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softElastikonShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGACLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGACLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGACLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softElastikonShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGACBees(on root: SCNNode) {
        if root.childNode(withName: "htGACBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGACBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softElastikonShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGACDew(on root: SCNNode) {
        if root.childNode(withName: "htGACDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGACDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softElastikonShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGACGrass(on root: SCNNode) {
        if root.childNode(withName: "htGACGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGACGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softElastikonShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGACButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGACButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGACButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softElastikonShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGACStone(on root: SCNNode) {
        if root.childNode(withName: "htGACStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGACStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softElastikonShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGACSoil(on root: SCNNode) {
        if root.childNode(withName: "htGACSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGACSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softElastikonShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGACCloth(on root: SCNNode) {
        if root.childNode(withName: "htGACCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGACCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softElastikonShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGACBase(on root: SCNNode) {
        if root.childNode(withName: "htGACBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGACBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softElastikonShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGACShadow(on root: SCNNode) {
        if root.childNode(withName: "htGACShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGACShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softElastikonShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElastikonShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
