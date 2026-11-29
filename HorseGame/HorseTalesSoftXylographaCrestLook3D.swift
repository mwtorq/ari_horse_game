import SceneKit
import UIKit

/// Soft HT SoftXylographaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftXylographaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGmiBlooms(on: root)
        addGmiStems(on: root)
        addGmiLeaves(on: root)
        addGmiBees(on: root)
        addGmiDew(on: root)
        addGmiGrass(on: root)
        addGmiButterfly(on: root)
        addGmiStone(on: root)
        addGmiSoil(on: root)
        addGmiCloth(on: root)
        addGmiBase(on: root)
        addGmiShadow(on: root)
        polishSoftXylographaCrestMaterials(on: root)
    }

    private static func addGmiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGmiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softXylographaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmiStems(on root: SCNNode) {
        if root.childNode(withName: "htGmiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softXylographaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGmiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGmiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softXylographaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGmiBees(on root: SCNNode) {
        if root.childNode(withName: "htGmiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softXylographaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmiDew(on root: SCNNode) {
        if root.childNode(withName: "htGmiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softXylographaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGmiGrass(on root: SCNNode) {
        if root.childNode(withName: "htGmiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softXylographaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGmiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGmiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softXylographaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGmiStone(on root: SCNNode) {
        if root.childNode(withName: "htGmiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softXylographaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGmiSoil(on root: SCNNode) {
        if root.childNode(withName: "htGmiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softXylographaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmiCloth(on root: SCNNode) {
        if root.childNode(withName: "htGmiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softXylographaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmiBase(on root: SCNNode) {
        if root.childNode(withName: "htGmiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softXylographaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGmiShadow(on root: SCNNode) {
        if root.childNode(withName: "htGmiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGmiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softXylographaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftXylographaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
