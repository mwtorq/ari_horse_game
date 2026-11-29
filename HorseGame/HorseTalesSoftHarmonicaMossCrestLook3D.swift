import SceneKit
import UIKit

/// Soft HT SoftHarmonicaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHarmonicaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIkuBlooms(on: root)
        addIkuStems(on: root)
        addIkuLeaves(on: root)
        addIkuBees(on: root)
        addIkuDew(on: root)
        addIkuGrass(on: root)
        addIkuButterfly(on: root)
        addIkuStone(on: root)
        addIkuSoil(on: root)
        addIkuCloth(on: root)
        addIkuBase(on: root)
        addIkuShadow(on: root)
        polishSoftHarmonicaMossCrestMaterials(on: root)
    }

    private static func addIkuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIkuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkuBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHarmonicaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIkuStems(on root: SCNNode) {
        if root.childNode(withName: "htIkuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkuStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHarmonicaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIkuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIkuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkuLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHarmonicaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIkuBees(on root: SCNNode) {
        if root.childNode(withName: "htIkuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkuBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHarmonicaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIkuDew(on root: SCNNode) {
        if root.childNode(withName: "htIkuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkuDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHarmonicaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIkuGrass(on root: SCNNode) {
        if root.childNode(withName: "htIkuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkuGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHarmonicaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIkuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIkuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkuButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHarmonicaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIkuStone(on root: SCNNode) {
        if root.childNode(withName: "htIkuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkuStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHarmonicaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIkuSoil(on root: SCNNode) {
        if root.childNode(withName: "htIkuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkuSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHarmonicaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIkuCloth(on root: SCNNode) {
        if root.childNode(withName: "htIkuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkuCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHarmonicaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIkuBase(on root: SCNNode) {
        if root.childNode(withName: "htIkuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkuBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHarmonicaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIkuShadow(on root: SCNNode) {
        if root.childNode(withName: "htIkuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIkuShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHarmonicaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHarmonicaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
