import SceneKit
import UIKit

/// Soft HT SoftQuillwortCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuillwortCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXaaBlooms(on: root)
        addXaaStems(on: root)
        addXaaLeaves(on: root)
        addXaaBees(on: root)
        addXaaDew(on: root)
        addXaaGrass(on: root)
        addXaaButterfly(on: root)
        addXaaStone(on: root)
        addXaaSoil(on: root)
        addXaaCloth(on: root)
        addXaaBase(on: root)
        addXaaShadow(on: root)
        polishSoftQuillwortCrestMaterials(on: root)
    }

    private static func addXaaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXaaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaaBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuillwortCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXaaStems(on root: SCNNode) {
        if root.childNode(withName: "htXaaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaaStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuillwortCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXaaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXaaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaaLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuillwortCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXaaBees(on root: SCNNode) {
        if root.childNode(withName: "htXaaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaaBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuillwortCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXaaDew(on root: SCNNode) {
        if root.childNode(withName: "htXaaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaaDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuillwortCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXaaGrass(on root: SCNNode) {
        if root.childNode(withName: "htXaaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaaGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuillwortCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXaaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXaaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaaButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuillwortCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXaaStone(on root: SCNNode) {
        if root.childNode(withName: "htXaaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaaStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuillwortCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXaaSoil(on root: SCNNode) {
        if root.childNode(withName: "htXaaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaaSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softQuillwortCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXaaCloth(on root: SCNNode) {
        if root.childNode(withName: "htXaaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaaCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softQuillwortCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXaaBase(on root: SCNNode) {
        if root.childNode(withName: "htXaaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaaBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softQuillwortCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXaaShadow(on root: SCNNode) {
        if root.childNode(withName: "htXaaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXaaShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softQuillwortCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuillwortCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
