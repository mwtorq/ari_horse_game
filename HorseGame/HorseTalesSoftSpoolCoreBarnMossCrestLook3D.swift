import SceneKit
import UIKit

/// Soft HT SoftSpoolCoreBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolCoreBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBVBlooms(on: root)
        addKBVStems(on: root)
        addKBVLeaves(on: root)
        addKBVBees(on: root)
        addKBVDew(on: root)
        addKBVGrass(on: root)
        addKBVButterfly(on: root)
        addKBVStone(on: root)
        addKBVSoil(on: root)
        addKBVCloth(on: root)
        addKBVBase(on: root)
        addKBVShadow(on: root)
        polishSoftSpoolCoreBarnMossCrestMaterials(on: root)
    }

    private static func addKBVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolCoreBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBVStems(on root: SCNNode) {
        if root.childNode(withName: "htKBVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolCoreBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolCoreBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBVBees(on root: SCNNode) {
        if root.childNode(withName: "htKBVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolCoreBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBVDew(on root: SCNNode) {
        if root.childNode(withName: "htKBVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolCoreBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBVGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolCoreBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolCoreBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBVStone(on root: SCNNode) {
        if root.childNode(withName: "htKBVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolCoreBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBVSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpoolCoreBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBVCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpoolCoreBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBVBase(on root: SCNNode) {
        if root.childNode(withName: "htKBVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpoolCoreBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBVShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpoolCoreBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolCoreBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
