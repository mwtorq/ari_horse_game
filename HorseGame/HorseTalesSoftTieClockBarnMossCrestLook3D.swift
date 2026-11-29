import SceneKit
import UIKit

/// Soft HT SoftTieClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILVBlooms(on: root)
        addILVStems(on: root)
        addILVLeaves(on: root)
        addILVBees(on: root)
        addILVDew(on: root)
        addILVGrass(on: root)
        addILVButterfly(on: root)
        addILVStone(on: root)
        addILVSoil(on: root)
        addILVCloth(on: root)
        addILVBase(on: root)
        addILVShadow(on: root)
        polishSoftTieClockBarnMossCrestMaterials(on: root)
    }

    private static func addILVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILVStems(on root: SCNNode) {
        if root.childNode(withName: "htILVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILVBees(on root: SCNNode) {
        if root.childNode(withName: "htILVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILVDew(on root: SCNNode) {
        if root.childNode(withName: "htILVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILVGrass(on root: SCNNode) {
        if root.childNode(withName: "htILVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILVStone(on root: SCNNode) {
        if root.childNode(withName: "htILVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILVSoil(on root: SCNNode) {
        if root.childNode(withName: "htILVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTieClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILVCloth(on root: SCNNode) {
        if root.childNode(withName: "htILVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTieClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILVBase(on root: SCNNode) {
        if root.childNode(withName: "htILVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTieClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILVShadow(on root: SCNNode) {
        if root.childNode(withName: "htILVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTieClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
