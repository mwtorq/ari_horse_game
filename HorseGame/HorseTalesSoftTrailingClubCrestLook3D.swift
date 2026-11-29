import SceneKit
import UIKit

/// Soft HT SoftTrailingClubCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailingClubCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZanBlooms(on: root)
        addZanStems(on: root)
        addZanLeaves(on: root)
        addZanBees(on: root)
        addZanDew(on: root)
        addZanGrass(on: root)
        addZanButterfly(on: root)
        addZanStone(on: root)
        addZanSoil(on: root)
        addZanCloth(on: root)
        addZanBase(on: root)
        addZanShadow(on: root)
        polishSoftTrailingClubCrestMaterials(on: root)
    }

    private static func addZanBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZanBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZanBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailingClubCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZanStems(on root: SCNNode) {
        if root.childNode(withName: "htZanStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZanStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailingClubCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZanLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZanLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZanLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailingClubCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZanBees(on root: SCNNode) {
        if root.childNode(withName: "htZanBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZanBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailingClubCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZanDew(on root: SCNNode) {
        if root.childNode(withName: "htZanDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZanDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailingClubCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZanGrass(on root: SCNNode) {
        if root.childNode(withName: "htZanGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZanGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailingClubCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZanButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZanButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZanButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailingClubCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZanStone(on root: SCNNode) {
        if root.childNode(withName: "htZanStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZanStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailingClubCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZanSoil(on root: SCNNode) {
        if root.childNode(withName: "htZanSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZanSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailingClubCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZanCloth(on root: SCNNode) {
        if root.childNode(withName: "htZanCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZanCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailingClubCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZanBase(on root: SCNNode) {
        if root.childNode(withName: "htZanBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZanBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailingClubCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZanShadow(on root: SCNNode) {
        if root.childNode(withName: "htZanShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZanShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailingClubCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailingClubCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
