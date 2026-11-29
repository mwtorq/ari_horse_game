import SceneKit
import UIKit

/// Soft HT SoftDecanterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDecanterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVVBlooms(on: root)
        addDVVStems(on: root)
        addDVVLeaves(on: root)
        addDVVBees(on: root)
        addDVVDew(on: root)
        addDVVGrass(on: root)
        addDVVButterfly(on: root)
        addDVVStone(on: root)
        addDVVSoil(on: root)
        addDVVCloth(on: root)
        addDVVBase(on: root)
        addDVVShadow(on: root)
        polishSoftDecanterMossCrestMaterials(on: root)
    }

    private static func addDVVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDecanterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVVStems(on root: SCNNode) {
        if root.childNode(withName: "htDVVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDecanterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDecanterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVVBees(on root: SCNNode) {
        if root.childNode(withName: "htDVVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDecanterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVVDew(on root: SCNNode) {
        if root.childNode(withName: "htDVVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDecanterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDecanterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDecanterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVVStone(on root: SCNNode) {
        if root.childNode(withName: "htDVVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDecanterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDecanterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDecanterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVVBase(on root: SCNNode) {
        if root.childNode(withName: "htDVVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDecanterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDecanterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDecanterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
