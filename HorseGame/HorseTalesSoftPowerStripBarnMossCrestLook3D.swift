import SceneKit
import UIKit

/// Soft HT SoftPowerStripBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPowerStripBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVXBlooms(on: root)
        addFVXStems(on: root)
        addFVXLeaves(on: root)
        addFVXBees(on: root)
        addFVXDew(on: root)
        addFVXGrass(on: root)
        addFVXButterfly(on: root)
        addFVXStone(on: root)
        addFVXSoil(on: root)
        addFVXCloth(on: root)
        addFVXBase(on: root)
        addFVXShadow(on: root)
        polishSoftPowerStripBarnMossCrestMaterials(on: root)
    }

    private static func addFVXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPowerStripBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVXStems(on root: SCNNode) {
        if root.childNode(withName: "htFVXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPowerStripBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPowerStripBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVXBees(on root: SCNNode) {
        if root.childNode(withName: "htFVXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPowerStripBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVXDew(on root: SCNNode) {
        if root.childNode(withName: "htFVXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPowerStripBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPowerStripBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPowerStripBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVXStone(on root: SCNNode) {
        if root.childNode(withName: "htFVXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPowerStripBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPowerStripBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPowerStripBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVXBase(on root: SCNNode) {
        if root.childNode(withName: "htFVXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPowerStripBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPowerStripBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPowerStripBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
