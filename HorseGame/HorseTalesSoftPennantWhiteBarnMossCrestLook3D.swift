import SceneKit
import UIKit

/// Soft HT SoftPennantWhiteBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantWhiteBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVBBlooms(on: root)
        addIVBStems(on: root)
        addIVBLeaves(on: root)
        addIVBBees(on: root)
        addIVBDew(on: root)
        addIVBGrass(on: root)
        addIVBButterfly(on: root)
        addIVBStone(on: root)
        addIVBSoil(on: root)
        addIVBCloth(on: root)
        addIVBBase(on: root)
        addIVBShadow(on: root)
        polishSoftPennantWhiteBarnMossCrestMaterials(on: root)
    }

    private static func addIVBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantWhiteBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVBStems(on root: SCNNode) {
        if root.childNode(withName: "htIVBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantWhiteBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantWhiteBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVBBees(on root: SCNNode) {
        if root.childNode(withName: "htIVBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantWhiteBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVBDew(on root: SCNNode) {
        if root.childNode(withName: "htIVBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantWhiteBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantWhiteBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantWhiteBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVBStone(on root: SCNNode) {
        if root.childNode(withName: "htIVBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantWhiteBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPennantWhiteBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPennantWhiteBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVBBase(on root: SCNNode) {
        if root.childNode(withName: "htIVBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPennantWhiteBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPennantWhiteBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantWhiteBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
