import SceneKit
import UIKit

/// Soft HT CattailGrove accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCattailGroveLook3D {

    static func applyAll(on root: SCNNode) {
        addCtgBlooms(on: root)
        addCtgStems(on: root)
        addCtgLeaves(on: root)
        addCtgBees(on: root)
        addCtgDew(on: root)
        addCtgGrass(on: root)
        addCtgButterfly(on: root)
        addCtgStone(on: root)
        addCtgSoil(on: root)
        addCtgCloth(on: root)
        addCtgBase(on: root)
        addCtgShadow(on: root)
        polishCattailGroveMaterials(on: root)
    }

    private static func addCtgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCtgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtgBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.cattailGroveBloom(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.35, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtgStems(on root: SCNNode) {
        if root.childNode(withName: "htCtgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtgStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.cattailGroveStem(index: i)
            st.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.18, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCtgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtgLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.cattailGroveLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.38, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCtgBees(on root: SCNNode) {
        if root.childNode(withName: "htCtgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtgBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.cattailGroveBee(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.12, 0.42, p.z + -0.30000000000000004)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtgDew(on root: SCNNode) {
        if root.childNode(withName: "htCtgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtgDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.cattailGroveDew(index: i)
            d.position = SCNVector3(p.x + 0.7000000000000001 + Float(i) * 0.08, 0.2, p.z + -0.35000000000000003)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCtgGrass(on root: SCNNode) {
        if root.childNode(withName: "htCtgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtgGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.cattailGroveGrass(index: i)
            g.position = SCNVector3(p.x + 0.55 + Float(i) * 0.1, 0.37, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCtgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCtgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtgButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.cattailGroveButterfly(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i) * 0.2, 0.48, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtgStone(on root: SCNNode) {
        if root.childNode(withName: "htCtgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtgStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.cattailGroveStone(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtgSoil(on root: SCNNode) {
        if root.childNode(withName: "htCtgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtgSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.cattailGroveSoil()
        so.position = SCNVector3(p.x + 0.8, 0.03, p.z + -0.35000000000000003)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addCtgCloth(on root: SCNNode) {
        if root.childNode(withName: "htCtgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtgCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.cattailGroveCloth()
        c.position = SCNVector3(p.x + 0.8, 0.04, p.z + -0.35000000000000003)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCtgBase(on root: SCNNode) {
        if root.childNode(withName: "htCtgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtgBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.cattailGroveBase()
        b.position = SCNVector3(p.x + 0.8, 0.01, p.z + -0.35000000000000003)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCtgShadow(on root: SCNNode) {
        if root.childNode(withName: "htCtgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtgShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.cattailGroveShadow()
        sh.position = SCNVector3(p.x + 0.8, 0.005, p.z + -0.35000000000000003)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCattailGroveMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
