import SceneKit
import UIKit

/// Soft HT SoftOreganoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOreganoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOrfBlooms(on: root)
        addOrfStems(on: root)
        addOrfLeaves(on: root)
        addOrfBees(on: root)
        addOrfDew(on: root)
        addOrfGrass(on: root)
        addOrfButterfly(on: root)
        addOrfStone(on: root)
        addOrfSoil(on: root)
        addOrfCloth(on: root)
        addOrfBase(on: root)
        addOrfShadow(on: root)
        polishSoftOreganoCrestMaterials(on: root)
    }

    private static func addOrfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOrfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrfBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOreganoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOrfStems(on root: SCNNode) {
        if root.childNode(withName: "htOrfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrfStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOreganoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOrfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOrfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrfLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOreganoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOrfBees(on root: SCNNode) {
        if root.childNode(withName: "htOrfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrfBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOreganoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOrfDew(on root: SCNNode) {
        if root.childNode(withName: "htOrfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrfDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOreganoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOrfGrass(on root: SCNNode) {
        if root.childNode(withName: "htOrfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrfGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOreganoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOrfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOrfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrfButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOreganoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOrfStone(on root: SCNNode) {
        if root.childNode(withName: "htOrfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrfStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOreganoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOrfSoil(on root: SCNNode) {
        if root.childNode(withName: "htOrfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrfSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOreganoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOrfCloth(on root: SCNNode) {
        if root.childNode(withName: "htOrfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrfCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOreganoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOrfBase(on root: SCNNode) {
        if root.childNode(withName: "htOrfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrfBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOreganoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOrfShadow(on root: SCNNode) {
        if root.childNode(withName: "htOrfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOrfShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softOreganoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOreganoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
