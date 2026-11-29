import SceneKit
import UIKit

/// Soft HT SoftTrophyPlaqueMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyPlaqueMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOVBlooms(on: root)
        addIOVStems(on: root)
        addIOVLeaves(on: root)
        addIOVBees(on: root)
        addIOVDew(on: root)
        addIOVGrass(on: root)
        addIOVButterfly(on: root)
        addIOVStone(on: root)
        addIOVSoil(on: root)
        addIOVCloth(on: root)
        addIOVBase(on: root)
        addIOVShadow(on: root)
        polishSoftTrophyPlaqueMossCrestMaterials(on: root)
    }

    private static func addIOVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyPlaqueMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOVStems(on root: SCNNode) {
        if root.childNode(withName: "htIOVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyPlaqueMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyPlaqueMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOVBees(on root: SCNNode) {
        if root.childNode(withName: "htIOVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyPlaqueMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOVDew(on root: SCNNode) {
        if root.childNode(withName: "htIOVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyPlaqueMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyPlaqueMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyPlaqueMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOVStone(on root: SCNNode) {
        if root.childNode(withName: "htIOVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyPlaqueMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrophyPlaqueMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrophyPlaqueMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOVBase(on root: SCNNode) {
        if root.childNode(withName: "htIOVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrophyPlaqueMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrophyPlaqueMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyPlaqueMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
