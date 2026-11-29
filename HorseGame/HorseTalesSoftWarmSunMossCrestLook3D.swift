import SceneKit
import UIKit

/// Soft HT SoftWarmSunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWarmSunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTauBlooms(on: root)
        addTauStems(on: root)
        addTauLeaves(on: root)
        addTauBees(on: root)
        addTauDew(on: root)
        addTauGrass(on: root)
        addTauButterfly(on: root)
        addTauStone(on: root)
        addTauSoil(on: root)
        addTauCloth(on: root)
        addTauBase(on: root)
        addTauShadow(on: root)
        polishSoftWarmSunMossCrestMaterials(on: root)
    }

    private static func addTauBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTauBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTauBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWarmSunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTauStems(on root: SCNNode) {
        if root.childNode(withName: "htTauStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTauStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWarmSunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTauLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTauLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTauLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWarmSunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTauBees(on root: SCNNode) {
        if root.childNode(withName: "htTauBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTauBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWarmSunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTauDew(on root: SCNNode) {
        if root.childNode(withName: "htTauDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTauDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWarmSunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTauGrass(on root: SCNNode) {
        if root.childNode(withName: "htTauGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTauGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWarmSunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTauButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTauButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTauButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWarmSunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTauStone(on root: SCNNode) {
        if root.childNode(withName: "htTauStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTauStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWarmSunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTauSoil(on root: SCNNode) {
        if root.childNode(withName: "htTauSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTauSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWarmSunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTauCloth(on root: SCNNode) {
        if root.childNode(withName: "htTauCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTauCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWarmSunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTauBase(on root: SCNNode) {
        if root.childNode(withName: "htTauBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTauBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWarmSunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTauShadow(on root: SCNNode) {
        if root.childNode(withName: "htTauShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTauShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWarmSunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWarmSunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
