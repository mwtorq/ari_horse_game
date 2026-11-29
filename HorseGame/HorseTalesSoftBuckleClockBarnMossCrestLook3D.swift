import SceneKit
import UIKit

/// Soft HT SoftBuckleClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKPEBlooms(on: root)
        addKPEStems(on: root)
        addKPELeaves(on: root)
        addKPEBees(on: root)
        addKPEDew(on: root)
        addKPEGrass(on: root)
        addKPEButterfly(on: root)
        addKPEStone(on: root)
        addKPESoil(on: root)
        addKPECloth(on: root)
        addKPEBase(on: root)
        addKPEShadow(on: root)
        polishSoftBuckleClockBarnMossCrestMaterials(on: root)
    }

    private static func addKPEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKPEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPEStems(on root: SCNNode) {
        if root.childNode(withName: "htKPEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPELeaves(on root: SCNNode) {
        if root.childNode(withName: "htKPELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKPEBees(on root: SCNNode) {
        if root.childNode(withName: "htKPEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPEDew(on root: SCNNode) {
        if root.childNode(withName: "htKPEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKPEGrass(on root: SCNNode) {
        if root.childNode(withName: "htKPEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKPEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKPEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPEStone(on root: SCNNode) {
        if root.childNode(withName: "htKPEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPESoil(on root: SCNNode) {
        if root.childNode(withName: "htKPESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuckleClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPECloth(on root: SCNNode) {
        if root.childNode(withName: "htKPECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuckleClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPEBase(on root: SCNNode) {
        if root.childNode(withName: "htKPEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuckleClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPEShadow(on root: SCNNode) {
        if root.childNode(withName: "htKPEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuckleClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
