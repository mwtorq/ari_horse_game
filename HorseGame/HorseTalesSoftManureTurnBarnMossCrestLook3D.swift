import SceneKit
import UIKit

/// Soft HT SoftManureTurnBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureTurnBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYXBlooms(on: root)
        addGYXStems(on: root)
        addGYXLeaves(on: root)
        addGYXBees(on: root)
        addGYXDew(on: root)
        addGYXGrass(on: root)
        addGYXButterfly(on: root)
        addGYXStone(on: root)
        addGYXSoil(on: root)
        addGYXCloth(on: root)
        addGYXBase(on: root)
        addGYXShadow(on: root)
        polishSoftManureTurnBarnMossCrestMaterials(on: root)
    }

    private static func addGYXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureTurnBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYXStems(on root: SCNNode) {
        if root.childNode(withName: "htGYXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureTurnBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureTurnBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYXBees(on root: SCNNode) {
        if root.childNode(withName: "htGYXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureTurnBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYXDew(on root: SCNNode) {
        if root.childNode(withName: "htGYXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureTurnBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureTurnBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureTurnBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYXStone(on root: SCNNode) {
        if root.childNode(withName: "htGYXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureTurnBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManureTurnBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManureTurnBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYXBase(on root: SCNNode) {
        if root.childNode(withName: "htGYXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManureTurnBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softManureTurnBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureTurnBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
