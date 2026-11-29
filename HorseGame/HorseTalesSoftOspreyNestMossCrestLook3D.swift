import SceneKit
import UIKit

/// Soft HT SoftOspreyNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOspreyNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYauBlooms(on: root)
        addYauStems(on: root)
        addYauLeaves(on: root)
        addYauBees(on: root)
        addYauDew(on: root)
        addYauGrass(on: root)
        addYauButterfly(on: root)
        addYauStone(on: root)
        addYauSoil(on: root)
        addYauCloth(on: root)
        addYauBase(on: root)
        addYauShadow(on: root)
        polishSoftOspreyNestMossCrestMaterials(on: root)
    }

    private static func addYauBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYauBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYauBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softOspreyNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYauStems(on root: SCNNode) {
        if root.childNode(withName: "htYauStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYauStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softOspreyNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYauLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYauLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYauLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softOspreyNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYauBees(on root: SCNNode) {
        if root.childNode(withName: "htYauBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYauBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softOspreyNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYauDew(on root: SCNNode) {
        if root.childNode(withName: "htYauDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYauDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softOspreyNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYauGrass(on root: SCNNode) {
        if root.childNode(withName: "htYauGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYauGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softOspreyNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYauButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYauButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYauButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softOspreyNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYauStone(on root: SCNNode) {
        if root.childNode(withName: "htYauStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYauStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softOspreyNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYauSoil(on root: SCNNode) {
        if root.childNode(withName: "htYauSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYauSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOspreyNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYauCloth(on root: SCNNode) {
        if root.childNode(withName: "htYauCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYauCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOspreyNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYauBase(on root: SCNNode) {
        if root.childNode(withName: "htYauBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYauBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOspreyNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYauShadow(on root: SCNNode) {
        if root.childNode(withName: "htYauShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYauShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softOspreyNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOspreyNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
