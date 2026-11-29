import SceneKit
import UIKit

/// Soft HT SoftGodwitNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGodwitNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMCBlooms(on: root)
        addBMCStems(on: root)
        addBMCLeaves(on: root)
        addBMCBees(on: root)
        addBMCDew(on: root)
        addBMCGrass(on: root)
        addBMCButterfly(on: root)
        addBMCStone(on: root)
        addBMCSoil(on: root)
        addBMCCloth(on: root)
        addBMCBase(on: root)
        addBMCShadow(on: root)
        polishSoftGodwitNestMossCrestMaterials(on: root)
    }

    private static func addBMCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGodwitNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMCStems(on root: SCNNode) {
        if root.childNode(withName: "htBMCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGodwitNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGodwitNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMCBees(on root: SCNNode) {
        if root.childNode(withName: "htBMCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGodwitNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMCDew(on root: SCNNode) {
        if root.childNode(withName: "htBMCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGodwitNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGodwitNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGodwitNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMCStone(on root: SCNNode) {
        if root.childNode(withName: "htBMCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGodwitNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGodwitNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGodwitNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMCBase(on root: SCNNode) {
        if root.childNode(withName: "htBMCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGodwitNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGodwitNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGodwitNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
