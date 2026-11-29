import SceneKit
import UIKit

/// Soft HT SoftPilophorusCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPilophorusCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZmiBlooms(on: root)
        addZmiStems(on: root)
        addZmiLeaves(on: root)
        addZmiBees(on: root)
        addZmiDew(on: root)
        addZmiGrass(on: root)
        addZmiButterfly(on: root)
        addZmiStone(on: root)
        addZmiSoil(on: root)
        addZmiCloth(on: root)
        addZmiBase(on: root)
        addZmiShadow(on: root)
        polishSoftPilophorusCrestMaterials(on: root)
    }

    private static func addZmiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZmiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPilophorusCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZmiStems(on root: SCNNode) {
        if root.childNode(withName: "htZmiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPilophorusCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZmiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZmiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPilophorusCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZmiBees(on root: SCNNode) {
        if root.childNode(withName: "htZmiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPilophorusCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZmiDew(on root: SCNNode) {
        if root.childNode(withName: "htZmiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPilophorusCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZmiGrass(on root: SCNNode) {
        if root.childNode(withName: "htZmiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPilophorusCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZmiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZmiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPilophorusCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZmiStone(on root: SCNNode) {
        if root.childNode(withName: "htZmiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPilophorusCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZmiSoil(on root: SCNNode) {
        if root.childNode(withName: "htZmiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPilophorusCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZmiCloth(on root: SCNNode) {
        if root.childNode(withName: "htZmiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPilophorusCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZmiBase(on root: SCNNode) {
        if root.childNode(withName: "htZmiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPilophorusCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZmiShadow(on root: SCNNode) {
        if root.childNode(withName: "htZmiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZmiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPilophorusCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPilophorusCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
