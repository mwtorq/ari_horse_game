import SceneKit
import UIKit

/// Soft HT SoftSphaerophorusCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSphaerophorusCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXmiBlooms(on: root)
        addXmiStems(on: root)
        addXmiLeaves(on: root)
        addXmiBees(on: root)
        addXmiDew(on: root)
        addXmiGrass(on: root)
        addXmiButterfly(on: root)
        addXmiStone(on: root)
        addXmiSoil(on: root)
        addXmiCloth(on: root)
        addXmiBase(on: root)
        addXmiShadow(on: root)
        polishSoftSphaerophorusCrestMaterials(on: root)
    }

    private static func addXmiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXmiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSphaerophorusCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXmiStems(on root: SCNNode) {
        if root.childNode(withName: "htXmiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSphaerophorusCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXmiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXmiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSphaerophorusCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXmiBees(on root: SCNNode) {
        if root.childNode(withName: "htXmiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSphaerophorusCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXmiDew(on root: SCNNode) {
        if root.childNode(withName: "htXmiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSphaerophorusCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXmiGrass(on root: SCNNode) {
        if root.childNode(withName: "htXmiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSphaerophorusCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXmiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXmiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSphaerophorusCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXmiStone(on root: SCNNode) {
        if root.childNode(withName: "htXmiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSphaerophorusCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXmiSoil(on root: SCNNode) {
        if root.childNode(withName: "htXmiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSphaerophorusCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXmiCloth(on root: SCNNode) {
        if root.childNode(withName: "htXmiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSphaerophorusCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXmiBase(on root: SCNNode) {
        if root.childNode(withName: "htXmiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSphaerophorusCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXmiShadow(on root: SCNNode) {
        if root.childNode(withName: "htXmiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSphaerophorusCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSphaerophorusCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
