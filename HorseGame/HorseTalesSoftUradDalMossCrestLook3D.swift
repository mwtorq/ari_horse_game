import SceneKit
import UIKit

/// Soft HT SoftUradDalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUradDalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACVBlooms(on: root)
        addACVStems(on: root)
        addACVLeaves(on: root)
        addACVBees(on: root)
        addACVDew(on: root)
        addACVGrass(on: root)
        addACVButterfly(on: root)
        addACVStone(on: root)
        addACVSoil(on: root)
        addACVCloth(on: root)
        addACVBase(on: root)
        addACVShadow(on: root)
        polishSoftUradDalMossCrestMaterials(on: root)
    }

    private static func addACVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACVBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softUradDalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACVStems(on root: SCNNode) {
        if root.childNode(withName: "htACVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACVStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softUradDalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACVLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softUradDalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACVBees(on root: SCNNode) {
        if root.childNode(withName: "htACVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACVBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softUradDalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACVDew(on root: SCNNode) {
        if root.childNode(withName: "htACVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACVDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softUradDalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACVGrass(on root: SCNNode) {
        if root.childNode(withName: "htACVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACVGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softUradDalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACVButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softUradDalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACVStone(on root: SCNNode) {
        if root.childNode(withName: "htACVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACVStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softUradDalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACVSoil(on root: SCNNode) {
        if root.childNode(withName: "htACVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACVSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUradDalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACVCloth(on root: SCNNode) {
        if root.childNode(withName: "htACVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACVCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUradDalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACVBase(on root: SCNNode) {
        if root.childNode(withName: "htACVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACVBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUradDalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACVShadow(on root: SCNNode) {
        if root.childNode(withName: "htACVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACVShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUradDalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUradDalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
