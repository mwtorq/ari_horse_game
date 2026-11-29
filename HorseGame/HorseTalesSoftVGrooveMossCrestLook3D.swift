import SceneKit
import UIKit

/// Soft HT SoftVGrooveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVGrooveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEVBlooms(on: root)
        addDEVStems(on: root)
        addDEVLeaves(on: root)
        addDEVBees(on: root)
        addDEVDew(on: root)
        addDEVGrass(on: root)
        addDEVButterfly(on: root)
        addDEVStone(on: root)
        addDEVSoil(on: root)
        addDEVCloth(on: root)
        addDEVBase(on: root)
        addDEVShadow(on: root)
        polishSoftVGrooveMossCrestMaterials(on: root)
    }

    private static func addDEVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEVBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softVGrooveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEVStems(on root: SCNNode) {
        if root.childNode(withName: "htDEVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEVStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softVGrooveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEVLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softVGrooveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEVBees(on root: SCNNode) {
        if root.childNode(withName: "htDEVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEVBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softVGrooveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEVDew(on root: SCNNode) {
        if root.childNode(withName: "htDEVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEVDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softVGrooveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEVGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softVGrooveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEVButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softVGrooveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEVStone(on root: SCNNode) {
        if root.childNode(withName: "htDEVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEVStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softVGrooveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDEVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEVSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVGrooveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDEVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEVCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVGrooveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEVBase(on root: SCNNode) {
        if root.childNode(withName: "htDEVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEVBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVGrooveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEVShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVGrooveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVGrooveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
