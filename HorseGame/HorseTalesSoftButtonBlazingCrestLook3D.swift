import SceneKit
import UIKit

/// Soft HT SoftButtonBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButtonBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBbxBlooms(on: root)
        addBbxStems(on: root)
        addBbxLeaves(on: root)
        addBbxBees(on: root)
        addBbxDew(on: root)
        addBbxGrass(on: root)
        addBbxButterfly(on: root)
        addBbxStone(on: root)
        addBbxSoil(on: root)
        addBbxCloth(on: root)
        addBbxBase(on: root)
        addBbxShadow(on: root)
        polishSoftButtonBlazingCrestMaterials(on: root)
    }

    private static func addBbxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBbxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softButtonBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbxStems(on root: SCNNode) {
        if root.childNode(withName: "htBbxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softButtonBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBbxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softButtonBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBbxBees(on root: SCNNode) {
        if root.childNode(withName: "htBbxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softButtonBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbxDew(on root: SCNNode) {
        if root.childNode(withName: "htBbxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softButtonBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBbxGrass(on root: SCNNode) {
        if root.childNode(withName: "htBbxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softButtonBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBbxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBbxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softButtonBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbxStone(on root: SCNNode) {
        if root.childNode(withName: "htBbxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softButtonBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbxSoil(on root: SCNNode) {
        if root.childNode(withName: "htBbxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softButtonBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbxCloth(on root: SCNNode) {
        if root.childNode(withName: "htBbxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softButtonBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbxBase(on root: SCNNode) {
        if root.childNode(withName: "htBbxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softButtonBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbxShadow(on root: SCNNode) {
        if root.childNode(withName: "htBbxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softButtonBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButtonBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
