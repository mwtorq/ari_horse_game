import SceneKit
import UIKit

/// Soft HT SoftPennyBunCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennyBunCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPesBlooms(on: root)
        addPesStems(on: root)
        addPesLeaves(on: root)
        addPesBees(on: root)
        addPesDew(on: root)
        addPesGrass(on: root)
        addPesButterfly(on: root)
        addPesStone(on: root)
        addPesSoil(on: root)
        addPesCloth(on: root)
        addPesBase(on: root)
        addPesShadow(on: root)
        polishSoftPennyBunCrestMaterials(on: root)
    }

    private static func addPesBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPesBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPesBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennyBunCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPesStems(on root: SCNNode) {
        if root.childNode(withName: "htPesStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPesStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennyBunCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPesLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPesLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPesLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennyBunCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPesBees(on root: SCNNode) {
        if root.childNode(withName: "htPesBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPesBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennyBunCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPesDew(on root: SCNNode) {
        if root.childNode(withName: "htPesDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPesDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennyBunCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPesGrass(on root: SCNNode) {
        if root.childNode(withName: "htPesGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPesGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennyBunCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPesButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPesButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPesButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennyBunCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPesStone(on root: SCNNode) {
        if root.childNode(withName: "htPesStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPesStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennyBunCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPesSoil(on root: SCNNode) {
        if root.childNode(withName: "htPesSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPesSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPennyBunCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPesCloth(on root: SCNNode) {
        if root.childNode(withName: "htPesCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPesCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPennyBunCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPesBase(on root: SCNNode) {
        if root.childNode(withName: "htPesBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPesBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPennyBunCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPesShadow(on root: SCNNode) {
        if root.childNode(withName: "htPesShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPesShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPennyBunCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennyBunCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
