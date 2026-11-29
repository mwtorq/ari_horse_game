import SceneKit
import UIKit

/// Soft HT SoftOspreyHoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOspreyHoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGauBlooms(on: root)
        addGauStems(on: root)
        addGauLeaves(on: root)
        addGauBees(on: root)
        addGauDew(on: root)
        addGauGrass(on: root)
        addGauButterfly(on: root)
        addGauStone(on: root)
        addGauSoil(on: root)
        addGauCloth(on: root)
        addGauBase(on: root)
        addGauShadow(on: root)
        polishSoftOspreyHoverMossCrestMaterials(on: root)
    }

    private static func addGauBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGauBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGauBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softOspreyHoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGauStems(on root: SCNNode) {
        if root.childNode(withName: "htGauStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGauStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softOspreyHoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGauLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGauLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGauLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softOspreyHoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGauBees(on root: SCNNode) {
        if root.childNode(withName: "htGauBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGauBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softOspreyHoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGauDew(on root: SCNNode) {
        if root.childNode(withName: "htGauDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGauDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softOspreyHoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGauGrass(on root: SCNNode) {
        if root.childNode(withName: "htGauGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGauGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softOspreyHoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGauButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGauButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGauButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softOspreyHoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGauStone(on root: SCNNode) {
        if root.childNode(withName: "htGauStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGauStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softOspreyHoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGauSoil(on root: SCNNode) {
        if root.childNode(withName: "htGauSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGauSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOspreyHoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGauCloth(on root: SCNNode) {
        if root.childNode(withName: "htGauCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGauCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOspreyHoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGauBase(on root: SCNNode) {
        if root.childNode(withName: "htGauBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGauBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOspreyHoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGauShadow(on root: SCNNode) {
        if root.childNode(withName: "htGauShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGauShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOspreyHoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOspreyHoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
