import SceneKit
import UIKit

/// Soft HT SoftBluestemCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBluestemCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBlxBlooms(on: root)
        addBlxStems(on: root)
        addBlxLeaves(on: root)
        addBlxBees(on: root)
        addBlxDew(on: root)
        addBlxGrass(on: root)
        addBlxButterfly(on: root)
        addBlxStone(on: root)
        addBlxSoil(on: root)
        addBlxCloth(on: root)
        addBlxBase(on: root)
        addBlxShadow(on: root)
        polishSoftBluestemCrestMaterials(on: root)
    }

    private static func addBlxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBlxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBluestemCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlxStems(on root: SCNNode) {
        if root.childNode(withName: "htBlxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBluestemCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBlxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBluestemCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBlxBees(on root: SCNNode) {
        if root.childNode(withName: "htBlxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBluestemCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlxDew(on root: SCNNode) {
        if root.childNode(withName: "htBlxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBluestemCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBlxGrass(on root: SCNNode) {
        if root.childNode(withName: "htBlxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBluestemCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBlxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBlxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBluestemCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlxStone(on root: SCNNode) {
        if root.childNode(withName: "htBlxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBluestemCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlxSoil(on root: SCNNode) {
        if root.childNode(withName: "htBlxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBluestemCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlxCloth(on root: SCNNode) {
        if root.childNode(withName: "htBlxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBluestemCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlxBase(on root: SCNNode) {
        if root.childNode(withName: "htBlxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBluestemCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlxShadow(on root: SCNNode) {
        if root.childNode(withName: "htBlxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBluestemCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBluestemCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
