import SceneKit
import UIKit

/// Soft HT SoftMuddlerStickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMuddlerStickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXVBlooms(on: root)
        addDXVStems(on: root)
        addDXVLeaves(on: root)
        addDXVBees(on: root)
        addDXVDew(on: root)
        addDXVGrass(on: root)
        addDXVButterfly(on: root)
        addDXVStone(on: root)
        addDXVSoil(on: root)
        addDXVCloth(on: root)
        addDXVBase(on: root)
        addDXVShadow(on: root)
        polishSoftMuddlerStickMossCrestMaterials(on: root)
    }

    private static func addDXVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMuddlerStickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXVStems(on root: SCNNode) {
        if root.childNode(withName: "htDXVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMuddlerStickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMuddlerStickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXVBees(on root: SCNNode) {
        if root.childNode(withName: "htDXVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMuddlerStickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXVDew(on root: SCNNode) {
        if root.childNode(withName: "htDXVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMuddlerStickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMuddlerStickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMuddlerStickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXVStone(on root: SCNNode) {
        if root.childNode(withName: "htDXVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMuddlerStickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMuddlerStickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMuddlerStickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXVBase(on root: SCNNode) {
        if root.childNode(withName: "htDXVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMuddlerStickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMuddlerStickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMuddlerStickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
