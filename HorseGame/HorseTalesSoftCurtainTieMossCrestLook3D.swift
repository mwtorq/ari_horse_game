import SceneKit
import UIKit

/// Soft HT SoftCurtainTieMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCurtainTieMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZVBlooms(on: root)
        addDZVStems(on: root)
        addDZVLeaves(on: root)
        addDZVBees(on: root)
        addDZVDew(on: root)
        addDZVGrass(on: root)
        addDZVButterfly(on: root)
        addDZVStone(on: root)
        addDZVSoil(on: root)
        addDZVCloth(on: root)
        addDZVBase(on: root)
        addDZVShadow(on: root)
        polishSoftCurtainTieMossCrestMaterials(on: root)
    }

    private static func addDZVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCurtainTieMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZVStems(on root: SCNNode) {
        if root.childNode(withName: "htDZVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCurtainTieMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCurtainTieMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZVBees(on root: SCNNode) {
        if root.childNode(withName: "htDZVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCurtainTieMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZVDew(on root: SCNNode) {
        if root.childNode(withName: "htDZVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCurtainTieMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCurtainTieMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCurtainTieMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZVStone(on root: SCNNode) {
        if root.childNode(withName: "htDZVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCurtainTieMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCurtainTieMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCurtainTieMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZVBase(on root: SCNNode) {
        if root.childNode(withName: "htDZVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCurtainTieMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCurtainTieMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCurtainTieMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
