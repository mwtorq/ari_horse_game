import SceneKit
import UIKit

/// Soft HT SoftRimHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHVBlooms(on: root)
        addKHVStems(on: root)
        addKHVLeaves(on: root)
        addKHVBees(on: root)
        addKHVDew(on: root)
        addKHVGrass(on: root)
        addKHVButterfly(on: root)
        addKHVStone(on: root)
        addKHVSoil(on: root)
        addKHVCloth(on: root)
        addKHVBase(on: root)
        addKHVShadow(on: root)
        polishSoftRimHangerMossCrestMaterials(on: root)
    }

    private static func addKHVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHVStems(on root: SCNNode) {
        if root.childNode(withName: "htKHVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHVBees(on root: SCNNode) {
        if root.childNode(withName: "htKHVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHVDew(on root: SCNNode) {
        if root.childNode(withName: "htKHVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHVGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHVStone(on root: SCNNode) {
        if root.childNode(withName: "htKHVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHVSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRimHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHVCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRimHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHVBase(on root: SCNNode) {
        if root.childNode(withName: "htKHVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRimHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHVShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRimHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
