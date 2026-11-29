import SceneKit
import UIKit

/// Soft HT SoftDetanglerShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDetanglerShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGAVBlooms(on: root)
        addGAVStems(on: root)
        addGAVLeaves(on: root)
        addGAVBees(on: root)
        addGAVDew(on: root)
        addGAVGrass(on: root)
        addGAVButterfly(on: root)
        addGAVStone(on: root)
        addGAVSoil(on: root)
        addGAVCloth(on: root)
        addGAVBase(on: root)
        addGAVShadow(on: root)
        polishSoftDetanglerShowMossCrestMaterials(on: root)
    }

    private static func addGAVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGAVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDetanglerShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAVStems(on root: SCNNode) {
        if root.childNode(withName: "htGAVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDetanglerShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGAVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDetanglerShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGAVBees(on root: SCNNode) {
        if root.childNode(withName: "htGAVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDetanglerShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAVDew(on root: SCNNode) {
        if root.childNode(withName: "htGAVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDetanglerShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGAVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGAVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDetanglerShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGAVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGAVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDetanglerShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAVStone(on root: SCNNode) {
        if root.childNode(withName: "htGAVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDetanglerShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGAVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDetanglerShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGAVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDetanglerShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAVBase(on root: SCNNode) {
        if root.childNode(withName: "htGAVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDetanglerShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGAVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDetanglerShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDetanglerShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
