import SceneKit
import UIKit

/// Soft HT SoftCatnipCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCatnipCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCnqBlooms(on: root)
        addCnqStems(on: root)
        addCnqLeaves(on: root)
        addCnqBees(on: root)
        addCnqDew(on: root)
        addCnqGrass(on: root)
        addCnqButterfly(on: root)
        addCnqStone(on: root)
        addCnqSoil(on: root)
        addCnqCloth(on: root)
        addCnqBase(on: root)
        addCnqShadow(on: root)
        polishSoftCatnipCrestMaterials(on: root)
    }

    private static func addCnqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCnqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCatnipCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnqStems(on root: SCNNode) {
        if root.childNode(withName: "htCnqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCatnipCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCnqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCatnipCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCnqBees(on root: SCNNode) {
        if root.childNode(withName: "htCnqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCatnipCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnqDew(on root: SCNNode) {
        if root.childNode(withName: "htCnqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCatnipCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCnqGrass(on root: SCNNode) {
        if root.childNode(withName: "htCnqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCatnipCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCnqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCnqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCatnipCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnqStone(on root: SCNNode) {
        if root.childNode(withName: "htCnqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCatnipCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnqSoil(on root: SCNNode) {
        if root.childNode(withName: "htCnqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCatnipCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnqCloth(on root: SCNNode) {
        if root.childNode(withName: "htCnqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCatnipCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnqBase(on root: SCNNode) {
        if root.childNode(withName: "htCnqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCatnipCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnqShadow(on root: SCNNode) {
        if root.childNode(withName: "htCnqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCatnipCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCatnipCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
