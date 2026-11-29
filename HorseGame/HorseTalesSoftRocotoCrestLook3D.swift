import SceneKit
import UIKit

/// Soft HT SoftRocotoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRocotoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRodBlooms(on: root)
        addRodStems(on: root)
        addRodLeaves(on: root)
        addRodBees(on: root)
        addRodDew(on: root)
        addRodGrass(on: root)
        addRodButterfly(on: root)
        addRodStone(on: root)
        addRodSoil(on: root)
        addRodCloth(on: root)
        addRodBase(on: root)
        addRodShadow(on: root)
        polishSoftRocotoCrestMaterials(on: root)
    }

    private static func addRodBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRodBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRodBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRocotoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRodStems(on root: SCNNode) {
        if root.childNode(withName: "htRodStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRodStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRocotoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRodLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRodLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRodLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRocotoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRodBees(on root: SCNNode) {
        if root.childNode(withName: "htRodBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRodBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRocotoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRodDew(on root: SCNNode) {
        if root.childNode(withName: "htRodDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRodDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRocotoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRodGrass(on root: SCNNode) {
        if root.childNode(withName: "htRodGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRodGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRocotoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRodButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRodButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRodButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRocotoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRodStone(on root: SCNNode) {
        if root.childNode(withName: "htRodStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRodStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRocotoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRodSoil(on root: SCNNode) {
        if root.childNode(withName: "htRodSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRodSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRocotoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRodCloth(on root: SCNNode) {
        if root.childNode(withName: "htRodCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRodCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRocotoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRodBase(on root: SCNNode) {
        if root.childNode(withName: "htRodBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRodBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRocotoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRodShadow(on root: SCNNode) {
        if root.childNode(withName: "htRodShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRodShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRocotoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRocotoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
