import SceneKit
import UIKit

/// Soft HT SoftYew accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYewLook3D {

    static func applyAll(on root: SCNNode) {
        addSywBlooms(on: root)
        addSywStems(on: root)
        addSywLeaves(on: root)
        addSywBees(on: root)
        addSywDew(on: root)
        addSywGrass(on: root)
        addSywButterfly(on: root)
        addSywStone(on: root)
        addSywSoil(on: root)
        addSywCloth(on: root)
        addSywBase(on: root)
        addSywShadow(on: root)
        polishSoftYewMaterials(on: root)
    }

    private static func addSywBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSywBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSywBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softYewBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSywStems(on root: SCNNode) {
        if root.childNode(withName: "htSywStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSywStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softYewStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSywLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSywLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSywLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softYewLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSywBees(on root: SCNNode) {
        if root.childNode(withName: "htSywBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSywBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softYewBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSywDew(on root: SCNNode) {
        if root.childNode(withName: "htSywDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSywDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softYewDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSywGrass(on root: SCNNode) {
        if root.childNode(withName: "htSywGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSywGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softYewGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSywButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSywButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSywButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softYewButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSywStone(on root: SCNNode) {
        if root.childNode(withName: "htSywStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSywStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softYewStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSywSoil(on root: SCNNode) {
        if root.childNode(withName: "htSywSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSywSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softYewSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSywCloth(on root: SCNNode) {
        if root.childNode(withName: "htSywCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSywCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softYewCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSywBase(on root: SCNNode) {
        if root.childNode(withName: "htSywBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSywBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softYewBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSywShadow(on root: SCNNode) {
        if root.childNode(withName: "htSywShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSywShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softYewShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYewMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
