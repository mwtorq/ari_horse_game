import SceneKit
import UIKit

/// Soft HT SoftStalactiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStalactiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXsjBlooms(on: root)
        addXsjStems(on: root)
        addXsjLeaves(on: root)
        addXsjBees(on: root)
        addXsjDew(on: root)
        addXsjGrass(on: root)
        addXsjButterfly(on: root)
        addXsjStone(on: root)
        addXsjSoil(on: root)
        addXsjCloth(on: root)
        addXsjBase(on: root)
        addXsjShadow(on: root)
        polishSoftStalactiteMossCrestMaterials(on: root)
    }

    private static func addXsjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXsjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsjBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStalactiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXsjStems(on root: SCNNode) {
        if root.childNode(withName: "htXsjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsjStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStalactiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXsjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXsjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsjLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStalactiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXsjBees(on root: SCNNode) {
        if root.childNode(withName: "htXsjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsjBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStalactiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXsjDew(on root: SCNNode) {
        if root.childNode(withName: "htXsjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsjDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStalactiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXsjGrass(on root: SCNNode) {
        if root.childNode(withName: "htXsjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsjGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStalactiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXsjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXsjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsjButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStalactiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXsjStone(on root: SCNNode) {
        if root.childNode(withName: "htXsjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsjStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStalactiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXsjSoil(on root: SCNNode) {
        if root.childNode(withName: "htXsjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsjSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStalactiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXsjCloth(on root: SCNNode) {
        if root.childNode(withName: "htXsjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsjCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStalactiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXsjBase(on root: SCNNode) {
        if root.childNode(withName: "htXsjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsjBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStalactiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXsjShadow(on root: SCNNode) {
        if root.childNode(withName: "htXsjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXsjShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStalactiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStalactiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
