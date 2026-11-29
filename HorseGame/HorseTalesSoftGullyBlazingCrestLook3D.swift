import SceneKit
import UIKit

/// Soft HT SoftGullyBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGullyBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGlyBlooms(on: root)
        addGlyStems(on: root)
        addGlyLeaves(on: root)
        addGlyBees(on: root)
        addGlyDew(on: root)
        addGlyGrass(on: root)
        addGlyButterfly(on: root)
        addGlyStone(on: root)
        addGlySoil(on: root)
        addGlyCloth(on: root)
        addGlyBase(on: root)
        addGlyShadow(on: root)
        polishSoftGullyBlazingCrestMaterials(on: root)
    }

    private static func addGlyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGlyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlyBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGullyBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGlyStems(on root: SCNNode) {
        if root.childNode(withName: "htGlyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlyStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGullyBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGlyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGlyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlyLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGullyBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGlyBees(on root: SCNNode) {
        if root.childNode(withName: "htGlyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlyBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGullyBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGlyDew(on root: SCNNode) {
        if root.childNode(withName: "htGlyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlyDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGullyBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGlyGrass(on root: SCNNode) {
        if root.childNode(withName: "htGlyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlyGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGullyBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGlyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGlyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlyButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGullyBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGlyStone(on root: SCNNode) {
        if root.childNode(withName: "htGlyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlyStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGullyBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGlySoil(on root: SCNNode) {
        if root.childNode(withName: "htGlySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlySoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGullyBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGlyCloth(on root: SCNNode) {
        if root.childNode(withName: "htGlyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlyCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGullyBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGlyBase(on root: SCNNode) {
        if root.childNode(withName: "htGlyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlyBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGullyBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGlyShadow(on root: SCNNode) {
        if root.childNode(withName: "htGlyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGlyShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGullyBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGullyBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
