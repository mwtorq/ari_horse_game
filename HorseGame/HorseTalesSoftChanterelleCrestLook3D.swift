import SceneKit
import UIKit

/// Soft HT SoftChanterelleCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChanterelleCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCnuBlooms(on: root)
        addCnuStems(on: root)
        addCnuLeaves(on: root)
        addCnuBees(on: root)
        addCnuDew(on: root)
        addCnuGrass(on: root)
        addCnuButterfly(on: root)
        addCnuStone(on: root)
        addCnuSoil(on: root)
        addCnuCloth(on: root)
        addCnuBase(on: root)
        addCnuShadow(on: root)
        polishSoftChanterelleCrestMaterials(on: root)
    }

    private static func addCnuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCnuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnuBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChanterelleCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnuStems(on root: SCNNode) {
        if root.childNode(withName: "htCnuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnuStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChanterelleCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCnuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnuLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChanterelleCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCnuBees(on root: SCNNode) {
        if root.childNode(withName: "htCnuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnuBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChanterelleCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnuDew(on root: SCNNode) {
        if root.childNode(withName: "htCnuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnuDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChanterelleCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCnuGrass(on root: SCNNode) {
        if root.childNode(withName: "htCnuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnuGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChanterelleCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCnuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCnuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnuButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChanterelleCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnuStone(on root: SCNNode) {
        if root.childNode(withName: "htCnuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnuStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChanterelleCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnuSoil(on root: SCNNode) {
        if root.childNode(withName: "htCnuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnuSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChanterelleCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnuCloth(on root: SCNNode) {
        if root.childNode(withName: "htCnuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnuCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChanterelleCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnuBase(on root: SCNNode) {
        if root.childNode(withName: "htCnuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnuBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChanterelleCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnuShadow(on root: SCNNode) {
        if root.childNode(withName: "htCnuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnuShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChanterelleCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChanterelleCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
