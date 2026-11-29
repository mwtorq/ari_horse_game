import SceneKit
import UIKit

/// Soft HT SoftPioppinoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPioppinoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBccBlooms(on: root)
        addBccStems(on: root)
        addBccLeaves(on: root)
        addBccBees(on: root)
        addBccDew(on: root)
        addBccGrass(on: root)
        addBccButterfly(on: root)
        addBccStone(on: root)
        addBccSoil(on: root)
        addBccCloth(on: root)
        addBccBase(on: root)
        addBccShadow(on: root)
        polishSoftPioppinoCrestMaterials(on: root)
    }

    private static func addBccBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBccBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBccBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPioppinoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBccStems(on root: SCNNode) {
        if root.childNode(withName: "htBccStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBccStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPioppinoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBccLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBccLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBccLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPioppinoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBccBees(on root: SCNNode) {
        if root.childNode(withName: "htBccBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBccBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPioppinoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBccDew(on root: SCNNode) {
        if root.childNode(withName: "htBccDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBccDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPioppinoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBccGrass(on root: SCNNode) {
        if root.childNode(withName: "htBccGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBccGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPioppinoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBccButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBccButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBccButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPioppinoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBccStone(on root: SCNNode) {
        if root.childNode(withName: "htBccStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBccStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPioppinoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBccSoil(on root: SCNNode) {
        if root.childNode(withName: "htBccSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBccSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPioppinoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBccCloth(on root: SCNNode) {
        if root.childNode(withName: "htBccCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBccCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPioppinoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBccBase(on root: SCNNode) {
        if root.childNode(withName: "htBccBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBccBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPioppinoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBccShadow(on root: SCNNode) {
        if root.childNode(withName: "htBccShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBccShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPioppinoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPioppinoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
