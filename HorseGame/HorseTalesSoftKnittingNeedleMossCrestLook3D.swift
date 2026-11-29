import SceneKit
import UIKit

/// Soft HT SoftKnittingNeedleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKnittingNeedleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKniBlooms(on: root)
        addKniStems(on: root)
        addKniLeaves(on: root)
        addKniBees(on: root)
        addKniDew(on: root)
        addKniGrass(on: root)
        addKniButterfly(on: root)
        addKniStone(on: root)
        addKniSoil(on: root)
        addKniCloth(on: root)
        addKniBase(on: root)
        addKniShadow(on: root)
        polishSoftKnittingNeedleMossCrestMaterials(on: root)
    }

    private static func addKniBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKniBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKniBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softKnittingNeedleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKniStems(on root: SCNNode) {
        if root.childNode(withName: "htKniStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKniStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softKnittingNeedleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKniLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKniLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKniLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softKnittingNeedleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKniBees(on root: SCNNode) {
        if root.childNode(withName: "htKniBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKniBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softKnittingNeedleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKniDew(on root: SCNNode) {
        if root.childNode(withName: "htKniDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKniDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softKnittingNeedleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKniGrass(on root: SCNNode) {
        if root.childNode(withName: "htKniGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKniGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softKnittingNeedleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKniButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKniButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKniButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softKnittingNeedleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKniStone(on root: SCNNode) {
        if root.childNode(withName: "htKniStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKniStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softKnittingNeedleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKniSoil(on root: SCNNode) {
        if root.childNode(withName: "htKniSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKniSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKnittingNeedleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKniCloth(on root: SCNNode) {
        if root.childNode(withName: "htKniCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKniCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKnittingNeedleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKniBase(on root: SCNNode) {
        if root.childNode(withName: "htKniBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKniBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKnittingNeedleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKniShadow(on root: SCNNode) {
        if root.childNode(withName: "htKniShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKniShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softKnittingNeedleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKnittingNeedleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
