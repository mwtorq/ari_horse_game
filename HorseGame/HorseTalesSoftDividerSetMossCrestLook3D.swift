import SceneKit
import UIKit

/// Soft HT SoftDividerSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDividerSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFVBlooms(on: root)
        addEFVStems(on: root)
        addEFVLeaves(on: root)
        addEFVBees(on: root)
        addEFVDew(on: root)
        addEFVGrass(on: root)
        addEFVButterfly(on: root)
        addEFVStone(on: root)
        addEFVSoil(on: root)
        addEFVCloth(on: root)
        addEFVBase(on: root)
        addEFVShadow(on: root)
        polishSoftDividerSetMossCrestMaterials(on: root)
    }

    private static func addEFVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softDividerSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFVStems(on root: SCNNode) {
        if root.childNode(withName: "htEFVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softDividerSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softDividerSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFVBees(on root: SCNNode) {
        if root.childNode(withName: "htEFVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softDividerSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFVDew(on root: SCNNode) {
        if root.childNode(withName: "htEFVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softDividerSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softDividerSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softDividerSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFVStone(on root: SCNNode) {
        if root.childNode(withName: "htEFVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softDividerSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDividerSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDividerSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFVBase(on root: SCNNode) {
        if root.childNode(withName: "htEFVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDividerSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softDividerSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDividerSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
