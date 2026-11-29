import SceneKit
import UIKit

/// Soft HT SoftMagneticStripMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMagneticStripMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYMBlooms(on: root)
        addCYMStems(on: root)
        addCYMLeaves(on: root)
        addCYMBees(on: root)
        addCYMDew(on: root)
        addCYMGrass(on: root)
        addCYMButterfly(on: root)
        addCYMStone(on: root)
        addCYMSoil(on: root)
        addCYMCloth(on: root)
        addCYMBase(on: root)
        addCYMShadow(on: root)
        polishSoftMagneticStripMossCrestMaterials(on: root)
    }

    private static func addCYMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYMBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMagneticStripMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYMStems(on root: SCNNode) {
        if root.childNode(withName: "htCYMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYMStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMagneticStripMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYMLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMagneticStripMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYMBees(on root: SCNNode) {
        if root.childNode(withName: "htCYMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYMBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMagneticStripMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYMDew(on root: SCNNode) {
        if root.childNode(withName: "htCYMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYMDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMagneticStripMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYMGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMagneticStripMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYMButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMagneticStripMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYMStone(on root: SCNNode) {
        if root.childNode(withName: "htCYMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYMStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMagneticStripMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYMSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMagneticStripMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYMCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMagneticStripMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYMBase(on root: SCNNode) {
        if root.childNode(withName: "htCYMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYMBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMagneticStripMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYMShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMagneticStripMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMagneticStripMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
