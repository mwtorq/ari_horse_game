import SceneKit
import UIKit

/// Soft HT SoftArborvitae accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArborvitaeLook3D {

    static func applyAll(on root: SCNNode) {
        addSavBlooms(on: root)
        addSavStems(on: root)
        addSavLeaves(on: root)
        addSavBees(on: root)
        addSavDew(on: root)
        addSavGrass(on: root)
        addSavButterfly(on: root)
        addSavStone(on: root)
        addSavSoil(on: root)
        addSavCloth(on: root)
        addSavBase(on: root)
        addSavShadow(on: root)
        polishSoftArborvitaeMaterials(on: root)
    }

    private static func addSavBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSavBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSavBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softArborvitaeBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSavStems(on root: SCNNode) {
        if root.childNode(withName: "htSavStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSavStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softArborvitaeStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSavLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSavLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSavLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softArborvitaeLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSavBees(on root: SCNNode) {
        if root.childNode(withName: "htSavBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSavBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softArborvitaeBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSavDew(on root: SCNNode) {
        if root.childNode(withName: "htSavDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSavDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softArborvitaeDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSavGrass(on root: SCNNode) {
        if root.childNode(withName: "htSavGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSavGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softArborvitaeGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSavButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSavButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSavButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softArborvitaeButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSavStone(on root: SCNNode) {
        if root.childNode(withName: "htSavStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSavStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softArborvitaeStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSavSoil(on root: SCNNode) {
        if root.childNode(withName: "htSavSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSavSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softArborvitaeSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSavCloth(on root: SCNNode) {
        if root.childNode(withName: "htSavCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSavCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softArborvitaeCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSavBase(on root: SCNNode) {
        if root.childNode(withName: "htSavBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSavBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softArborvitaeBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSavShadow(on root: SCNNode) {
        if root.childNode(withName: "htSavShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSavShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softArborvitaeShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArborvitaeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
