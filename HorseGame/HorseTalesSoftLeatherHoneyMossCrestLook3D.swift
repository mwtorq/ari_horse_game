import SceneKit
import UIKit

/// Soft HT SoftLeatherHoneyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeatherHoneyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEZBlooms(on: root)
        addFEZStems(on: root)
        addFEZLeaves(on: root)
        addFEZBees(on: root)
        addFEZDew(on: root)
        addFEZGrass(on: root)
        addFEZButterfly(on: root)
        addFEZStone(on: root)
        addFEZSoil(on: root)
        addFEZCloth(on: root)
        addFEZBase(on: root)
        addFEZShadow(on: root)
        polishSoftLeatherHoneyMossCrestMaterials(on: root)
    }

    private static func addFEZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeatherHoneyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEZStems(on root: SCNNode) {
        if root.childNode(withName: "htFEZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeatherHoneyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeatherHoneyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEZBees(on root: SCNNode) {
        if root.childNode(withName: "htFEZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeatherHoneyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEZDew(on root: SCNNode) {
        if root.childNode(withName: "htFEZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeatherHoneyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeatherHoneyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeatherHoneyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEZStone(on root: SCNNode) {
        if root.childNode(withName: "htFEZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeatherHoneyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFEZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeatherHoneyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFEZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeatherHoneyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEZBase(on root: SCNNode) {
        if root.childNode(withName: "htFEZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeatherHoneyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLeatherHoneyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeatherHoneyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
