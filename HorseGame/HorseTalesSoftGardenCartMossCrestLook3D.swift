import SceneKit
import UIKit

/// Soft HT SoftGardenCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGardenCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZPBlooms(on: root)
        addBZPStems(on: root)
        addBZPLeaves(on: root)
        addBZPBees(on: root)
        addBZPDew(on: root)
        addBZPGrass(on: root)
        addBZPButterfly(on: root)
        addBZPStone(on: root)
        addBZPSoil(on: root)
        addBZPCloth(on: root)
        addBZPBase(on: root)
        addBZPShadow(on: root)
        polishSoftGardenCartMossCrestMaterials(on: root)
    }

    private static func addBZPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZPBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGardenCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZPStems(on root: SCNNode) {
        if root.childNode(withName: "htBZPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZPStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGardenCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZPLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGardenCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZPBees(on root: SCNNode) {
        if root.childNode(withName: "htBZPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZPBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGardenCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZPDew(on root: SCNNode) {
        if root.childNode(withName: "htBZPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZPDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGardenCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZPGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGardenCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZPButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGardenCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZPStone(on root: SCNNode) {
        if root.childNode(withName: "htBZPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZPStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGardenCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZPSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGardenCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZPCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGardenCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZPBase(on root: SCNNode) {
        if root.childNode(withName: "htBZPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZPBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGardenCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZPShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGardenCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGardenCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
