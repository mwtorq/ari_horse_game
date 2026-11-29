import SceneKit
import UIKit

/// Soft HT SoftGayfeatherCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGayfeatherCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGfcBlooms(on: root)
        addGfcStems(on: root)
        addGfcLeaves(on: root)
        addGfcBees(on: root)
        addGfcDew(on: root)
        addGfcGrass(on: root)
        addGfcButterfly(on: root)
        addGfcStone(on: root)
        addGfcSoil(on: root)
        addGfcCloth(on: root)
        addGfcBase(on: root)
        addGfcShadow(on: root)
        polishSoftGayfeatherCrestMaterials(on: root)
    }

    private static func addGfcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGfcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfcBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGayfeatherCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGfcStems(on root: SCNNode) {
        if root.childNode(withName: "htGfcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfcStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGayfeatherCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGfcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGfcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfcLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGayfeatherCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGfcBees(on root: SCNNode) {
        if root.childNode(withName: "htGfcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfcBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGayfeatherCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGfcDew(on root: SCNNode) {
        if root.childNode(withName: "htGfcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfcDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGayfeatherCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGfcGrass(on root: SCNNode) {
        if root.childNode(withName: "htGfcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfcGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGayfeatherCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGfcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGfcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfcButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGayfeatherCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGfcStone(on root: SCNNode) {
        if root.childNode(withName: "htGfcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfcStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGayfeatherCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGfcSoil(on root: SCNNode) {
        if root.childNode(withName: "htGfcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfcSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGayfeatherCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGfcCloth(on root: SCNNode) {
        if root.childNode(withName: "htGfcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfcCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGayfeatherCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGfcBase(on root: SCNNode) {
        if root.childNode(withName: "htGfcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfcBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGayfeatherCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGfcShadow(on root: SCNNode) {
        if root.childNode(withName: "htGfcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGfcShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGayfeatherCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGayfeatherCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
