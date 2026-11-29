import SceneKit
import UIKit

/// Soft HT SoftBranchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBranchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBraBlooms(on: root)
        addBraStems(on: root)
        addBraLeaves(on: root)
        addBraBees(on: root)
        addBraDew(on: root)
        addBraGrass(on: root)
        addBraButterfly(on: root)
        addBraStone(on: root)
        addBraSoil(on: root)
        addBraCloth(on: root)
        addBraBase(on: root)
        addBraShadow(on: root)
        polishSoftBranchMossCrestMaterials(on: root)
    }

    private static func addBraBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBraBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBraBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBranchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBraStems(on root: SCNNode) {
        if root.childNode(withName: "htBraStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBraStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBranchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBraLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBraLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBraLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBranchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBraBees(on root: SCNNode) {
        if root.childNode(withName: "htBraBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBraBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBranchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBraDew(on root: SCNNode) {
        if root.childNode(withName: "htBraDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBraDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBranchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBraGrass(on root: SCNNode) {
        if root.childNode(withName: "htBraGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBraGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBranchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBraButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBraButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBraButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBranchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBraStone(on root: SCNNode) {
        if root.childNode(withName: "htBraStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBraStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBranchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBraSoil(on root: SCNNode) {
        if root.childNode(withName: "htBraSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBraSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBranchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBraCloth(on root: SCNNode) {
        if root.childNode(withName: "htBraCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBraCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBranchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBraBase(on root: SCNNode) {
        if root.childNode(withName: "htBraBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBraBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBranchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBraShadow(on root: SCNNode) {
        if root.childNode(withName: "htBraShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBraShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBranchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBranchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
