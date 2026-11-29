import SceneKit
import UIKit

/// Soft HT SoftLaurel accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelLook3D {

    static func applyAll(on root: SCNNode) {
        addSlrBlooms(on: root)
        addSlrStems(on: root)
        addSlrLeaves(on: root)
        addSlrBees(on: root)
        addSlrDew(on: root)
        addSlrGrass(on: root)
        addSlrButterfly(on: root)
        addSlrStone(on: root)
        addSlrSoil(on: root)
        addSlrCloth(on: root)
        addSlrBase(on: root)
        addSlrShadow(on: root)
        polishSoftLaurelMaterials(on: root)
    }

    private static func addSlrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSlrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlrBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlrStems(on root: SCNNode) {
        if root.childNode(withName: "htSlrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlrStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSlrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlrLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSlrBees(on root: SCNNode) {
        if root.childNode(withName: "htSlrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlrBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlrDew(on root: SCNNode) {
        if root.childNode(withName: "htSlrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlrDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSlrGrass(on root: SCNNode) {
        if root.childNode(withName: "htSlrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlrGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSlrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSlrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlrButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlrStone(on root: SCNNode) {
        if root.childNode(withName: "htSlrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlrStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlrSoil(on root: SCNNode) {
        if root.childNode(withName: "htSlrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlrSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlrCloth(on root: SCNNode) {
        if root.childNode(withName: "htSlrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlrCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlrBase(on root: SCNNode) {
        if root.childNode(withName: "htSlrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlrBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlrShadow(on root: SCNNode) {
        if root.childNode(withName: "htSlrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlrShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
