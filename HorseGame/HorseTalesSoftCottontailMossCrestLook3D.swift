import SceneKit
import UIKit

/// Soft HT SoftCottontailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCottontailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUfpBlooms(on: root)
        addUfpStems(on: root)
        addUfpLeaves(on: root)
        addUfpBees(on: root)
        addUfpDew(on: root)
        addUfpGrass(on: root)
        addUfpButterfly(on: root)
        addUfpStone(on: root)
        addUfpSoil(on: root)
        addUfpCloth(on: root)
        addUfpBase(on: root)
        addUfpShadow(on: root)
        polishSoftCottontailMossCrestMaterials(on: root)
    }

    private static func addUfpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUfpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfpBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCottontailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUfpStems(on root: SCNNode) {
        if root.childNode(withName: "htUfpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfpStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCottontailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUfpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUfpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfpLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCottontailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUfpBees(on root: SCNNode) {
        if root.childNode(withName: "htUfpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfpBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCottontailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUfpDew(on root: SCNNode) {
        if root.childNode(withName: "htUfpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfpDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCottontailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUfpGrass(on root: SCNNode) {
        if root.childNode(withName: "htUfpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfpGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCottontailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUfpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUfpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfpButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCottontailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUfpStone(on root: SCNNode) {
        if root.childNode(withName: "htUfpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfpStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCottontailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUfpSoil(on root: SCNNode) {
        if root.childNode(withName: "htUfpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfpSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCottontailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUfpCloth(on root: SCNNode) {
        if root.childNode(withName: "htUfpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfpCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCottontailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUfpBase(on root: SCNNode) {
        if root.childNode(withName: "htUfpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfpBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCottontailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUfpShadow(on root: SCNNode) {
        if root.childNode(withName: "htUfpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUfpShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCottontailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCottontailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
