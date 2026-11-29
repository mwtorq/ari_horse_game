import SceneKit
import UIKit

/// Soft HT SoftTimothyCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTimothyCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTmyBlooms(on: root)
        addTmyStems(on: root)
        addTmyLeaves(on: root)
        addTmyBees(on: root)
        addTmyDew(on: root)
        addTmyGrass(on: root)
        addTmyButterfly(on: root)
        addTmyStone(on: root)
        addTmySoil(on: root)
        addTmyCloth(on: root)
        addTmyBase(on: root)
        addTmyShadow(on: root)
        polishSoftTimothyCrestMaterials(on: root)
    }

    private static func addTmyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTmyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmyBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTimothyCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTmyStems(on root: SCNNode) {
        if root.childNode(withName: "htTmyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmyStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTimothyCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTmyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTmyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmyLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTimothyCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTmyBees(on root: SCNNode) {
        if root.childNode(withName: "htTmyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmyBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTimothyCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTmyDew(on root: SCNNode) {
        if root.childNode(withName: "htTmyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmyDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTimothyCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTmyGrass(on root: SCNNode) {
        if root.childNode(withName: "htTmyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmyGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTimothyCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTmyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTmyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmyButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTimothyCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTmyStone(on root: SCNNode) {
        if root.childNode(withName: "htTmyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmyStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTimothyCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTmySoil(on root: SCNNode) {
        if root.childNode(withName: "htTmySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmySoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTimothyCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTmyCloth(on root: SCNNode) {
        if root.childNode(withName: "htTmyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmyCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTimothyCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTmyBase(on root: SCNNode) {
        if root.childNode(withName: "htTmyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmyBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTimothyCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTmyShadow(on root: SCNNode) {
        if root.childNode(withName: "htTmyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTmyShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTimothyCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTimothyCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
