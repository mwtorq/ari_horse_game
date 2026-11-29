import SceneKit
import UIKit

/// Soft HT SoftBobbinLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDVBlooms(on: root)
        addKDVStems(on: root)
        addKDVLeaves(on: root)
        addKDVBees(on: root)
        addKDVDew(on: root)
        addKDVGrass(on: root)
        addKDVButterfly(on: root)
        addKDVStone(on: root)
        addKDVSoil(on: root)
        addKDVCloth(on: root)
        addKDVBase(on: root)
        addKDVShadow(on: root)
        polishSoftBobbinLabelMossCrestMaterials(on: root)
    }

    private static func addKDVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDVStems(on root: SCNNode) {
        if root.childNode(withName: "htKDVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDVBees(on root: SCNNode) {
        if root.childNode(withName: "htKDVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDVDew(on root: SCNNode) {
        if root.childNode(withName: "htKDVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDVGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDVStone(on root: SCNNode) {
        if root.childNode(withName: "htKDVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDVSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBobbinLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDVCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBobbinLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDVBase(on root: SCNNode) {
        if root.childNode(withName: "htKDVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBobbinLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDVShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBobbinLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
