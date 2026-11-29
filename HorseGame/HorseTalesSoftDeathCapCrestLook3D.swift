import SceneKit
import UIKit

/// Soft HT SoftDeathCapCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDeathCapCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRorBlooms(on: root)
        addRorStems(on: root)
        addRorLeaves(on: root)
        addRorBees(on: root)
        addRorDew(on: root)
        addRorGrass(on: root)
        addRorButterfly(on: root)
        addRorStone(on: root)
        addRorSoil(on: root)
        addRorCloth(on: root)
        addRorBase(on: root)
        addRorShadow(on: root)
        polishSoftDeathCapCrestMaterials(on: root)
    }

    private static func addRorBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRorBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRorBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDeathCapCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRorStems(on root: SCNNode) {
        if root.childNode(withName: "htRorStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRorStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDeathCapCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRorLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRorLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRorLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDeathCapCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRorBees(on root: SCNNode) {
        if root.childNode(withName: "htRorBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRorBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDeathCapCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRorDew(on root: SCNNode) {
        if root.childNode(withName: "htRorDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRorDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDeathCapCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRorGrass(on root: SCNNode) {
        if root.childNode(withName: "htRorGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRorGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDeathCapCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRorButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRorButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRorButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDeathCapCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRorStone(on root: SCNNode) {
        if root.childNode(withName: "htRorStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRorStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDeathCapCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRorSoil(on root: SCNNode) {
        if root.childNode(withName: "htRorSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRorSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDeathCapCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRorCloth(on root: SCNNode) {
        if root.childNode(withName: "htRorCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRorCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDeathCapCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRorBase(on root: SCNNode) {
        if root.childNode(withName: "htRorBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRorBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDeathCapCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRorShadow(on root: SCNNode) {
        if root.childNode(withName: "htRorShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRorShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDeathCapCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDeathCapCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
