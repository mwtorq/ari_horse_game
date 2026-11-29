import SceneKit
import UIKit

/// Soft HT SoftOak accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOakLook3D {

    static func applyAll(on root: SCNNode) {
        addSokBlooms(on: root)
        addSokStems(on: root)
        addSokLeaves(on: root)
        addSokBees(on: root)
        addSokDew(on: root)
        addSokGrass(on: root)
        addSokButterfly(on: root)
        addSokStone(on: root)
        addSokSoil(on: root)
        addSokCloth(on: root)
        addSokBase(on: root)
        addSokShadow(on: root)
        polishSoftOakMaterials(on: root)
    }

    private static func addSokBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSokBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSokBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softOakBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSokStems(on root: SCNNode) {
        if root.childNode(withName: "htSokStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSokStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softOakStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSokLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSokLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSokLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softOakLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSokBees(on root: SCNNode) {
        if root.childNode(withName: "htSokBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSokBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softOakBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSokDew(on root: SCNNode) {
        if root.childNode(withName: "htSokDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSokDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softOakDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSokGrass(on root: SCNNode) {
        if root.childNode(withName: "htSokGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSokGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softOakGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSokButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSokButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSokButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softOakButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSokStone(on root: SCNNode) {
        if root.childNode(withName: "htSokStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSokStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softOakStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSokSoil(on root: SCNNode) {
        if root.childNode(withName: "htSokSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSokSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.softOakSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSokCloth(on root: SCNNode) {
        if root.childNode(withName: "htSokCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSokCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.softOakCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSokBase(on root: SCNNode) {
        if root.childNode(withName: "htSokBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSokBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.softOakBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSokShadow(on root: SCNNode) {
        if root.childNode(withName: "htSokShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSokShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.softOakShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSoftOakMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
