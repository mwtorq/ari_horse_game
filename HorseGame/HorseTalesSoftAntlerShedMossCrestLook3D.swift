import SceneKit
import UIKit

/// Soft HT SoftAntlerShedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAntlerShedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZiqBlooms(on: root)
        addZiqStems(on: root)
        addZiqLeaves(on: root)
        addZiqBees(on: root)
        addZiqDew(on: root)
        addZiqGrass(on: root)
        addZiqButterfly(on: root)
        addZiqStone(on: root)
        addZiqSoil(on: root)
        addZiqCloth(on: root)
        addZiqBase(on: root)
        addZiqShadow(on: root)
        polishSoftAntlerShedMossCrestMaterials(on: root)
    }

    private static func addZiqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZiqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiqBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softAntlerShedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZiqStems(on root: SCNNode) {
        if root.childNode(withName: "htZiqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiqStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softAntlerShedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZiqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZiqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiqLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softAntlerShedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZiqBees(on root: SCNNode) {
        if root.childNode(withName: "htZiqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiqBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softAntlerShedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZiqDew(on root: SCNNode) {
        if root.childNode(withName: "htZiqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiqDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softAntlerShedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZiqGrass(on root: SCNNode) {
        if root.childNode(withName: "htZiqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiqGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softAntlerShedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZiqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZiqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiqButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softAntlerShedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZiqStone(on root: SCNNode) {
        if root.childNode(withName: "htZiqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiqStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softAntlerShedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZiqSoil(on root: SCNNode) {
        if root.childNode(withName: "htZiqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiqSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAntlerShedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZiqCloth(on root: SCNNode) {
        if root.childNode(withName: "htZiqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiqCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAntlerShedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZiqBase(on root: SCNNode) {
        if root.childNode(withName: "htZiqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiqBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAntlerShedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZiqShadow(on root: SCNNode) {
        if root.childNode(withName: "htZiqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiqShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAntlerShedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAntlerShedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
