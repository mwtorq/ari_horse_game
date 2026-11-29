import SceneKit
import UIKit

/// Soft HT SoftPonyClubMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPonyClubMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMbfBlooms(on: root)
        addMbfStems(on: root)
        addMbfLeaves(on: root)
        addMbfBees(on: root)
        addMbfDew(on: root)
        addMbfGrass(on: root)
        addMbfButterfly(on: root)
        addMbfStone(on: root)
        addMbfSoil(on: root)
        addMbfCloth(on: root)
        addMbfBase(on: root)
        addMbfShadow(on: root)
        polishSoftPonyClubMossCrestMaterials(on: root)
    }

    private static func addMbfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMbfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbfBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPonyClubMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbfStems(on root: SCNNode) {
        if root.childNode(withName: "htMbfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbfStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPonyClubMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMbfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbfLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPonyClubMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMbfBees(on root: SCNNode) {
        if root.childNode(withName: "htMbfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbfBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPonyClubMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbfDew(on root: SCNNode) {
        if root.childNode(withName: "htMbfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbfDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPonyClubMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMbfGrass(on root: SCNNode) {
        if root.childNode(withName: "htMbfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbfGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPonyClubMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMbfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMbfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbfButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPonyClubMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbfStone(on root: SCNNode) {
        if root.childNode(withName: "htMbfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbfStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPonyClubMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbfSoil(on root: SCNNode) {
        if root.childNode(withName: "htMbfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbfSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPonyClubMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbfCloth(on root: SCNNode) {
        if root.childNode(withName: "htMbfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbfCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPonyClubMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbfBase(on root: SCNNode) {
        if root.childNode(withName: "htMbfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbfBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPonyClubMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbfShadow(on root: SCNNode) {
        if root.childNode(withName: "htMbfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbfShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPonyClubMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPonyClubMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
