import SceneKit
import UIKit

/// Soft HT SoftChapsClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHBBlooms(on: root)
        addIHBStems(on: root)
        addIHBLeaves(on: root)
        addIHBBees(on: root)
        addIHBDew(on: root)
        addIHBGrass(on: root)
        addIHBButterfly(on: root)
        addIHBStone(on: root)
        addIHBSoil(on: root)
        addIHBCloth(on: root)
        addIHBBase(on: root)
        addIHBShadow(on: root)
        polishSoftChapsClockBarnMossCrestMaterials(on: root)
    }

    private static func addIHBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHBStems(on root: SCNNode) {
        if root.childNode(withName: "htIHBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHBBees(on root: SCNNode) {
        if root.childNode(withName: "htIHBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHBDew(on root: SCNNode) {
        if root.childNode(withName: "htIHBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHBStone(on root: SCNNode) {
        if root.childNode(withName: "htIHBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChapsClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChapsClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHBBase(on root: SCNNode) {
        if root.childNode(withName: "htIHBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChapsClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChapsClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
