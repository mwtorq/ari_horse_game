import SceneKit
import UIKit

/// Soft HT SoftManureLimeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureLimeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYLBlooms(on: root)
        addGYLStems(on: root)
        addGYLLeaves(on: root)
        addGYLBees(on: root)
        addGYLDew(on: root)
        addGYLGrass(on: root)
        addGYLButterfly(on: root)
        addGYLStone(on: root)
        addGYLSoil(on: root)
        addGYLCloth(on: root)
        addGYLBase(on: root)
        addGYLShadow(on: root)
        polishSoftManureLimeBarnMossCrestMaterials(on: root)
    }

    private static func addGYLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureLimeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYLStems(on root: SCNNode) {
        if root.childNode(withName: "htGYLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureLimeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureLimeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYLBees(on root: SCNNode) {
        if root.childNode(withName: "htGYLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureLimeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYLDew(on root: SCNNode) {
        if root.childNode(withName: "htGYLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureLimeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureLimeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureLimeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYLStone(on root: SCNNode) {
        if root.childNode(withName: "htGYLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureLimeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softManureLimeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softManureLimeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYLBase(on root: SCNNode) {
        if root.childNode(withName: "htGYLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softManureLimeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softManureLimeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureLimeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
