import SceneKit
import UIKit

/// Soft HT SoftChickpeaBushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChickpeaBushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABZBlooms(on: root)
        addABZStems(on: root)
        addABZLeaves(on: root)
        addABZBees(on: root)
        addABZDew(on: root)
        addABZGrass(on: root)
        addABZButterfly(on: root)
        addABZStone(on: root)
        addABZSoil(on: root)
        addABZCloth(on: root)
        addABZBase(on: root)
        addABZShadow(on: root)
        polishSoftChickpeaBushMossCrestMaterials(on: root)
    }

    private static func addABZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChickpeaBushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABZStems(on root: SCNNode) {
        if root.childNode(withName: "htABZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChickpeaBushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChickpeaBushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABZBees(on root: SCNNode) {
        if root.childNode(withName: "htABZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChickpeaBushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABZDew(on root: SCNNode) {
        if root.childNode(withName: "htABZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChickpeaBushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABZGrass(on root: SCNNode) {
        if root.childNode(withName: "htABZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChickpeaBushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChickpeaBushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABZStone(on root: SCNNode) {
        if root.childNode(withName: "htABZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChickpeaBushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABZSoil(on root: SCNNode) {
        if root.childNode(withName: "htABZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickpeaBushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABZCloth(on root: SCNNode) {
        if root.childNode(withName: "htABZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickpeaBushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABZBase(on root: SCNNode) {
        if root.childNode(withName: "htABZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickpeaBushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABZShadow(on root: SCNNode) {
        if root.childNode(withName: "htABZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickpeaBushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChickpeaBushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
