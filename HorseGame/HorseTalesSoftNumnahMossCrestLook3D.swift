import SceneKit
import UIKit

/// Soft HT SoftNumnahMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumnahMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYLBlooms(on: root)
        addAYLStems(on: root)
        addAYLLeaves(on: root)
        addAYLBees(on: root)
        addAYLDew(on: root)
        addAYLGrass(on: root)
        addAYLButterfly(on: root)
        addAYLStone(on: root)
        addAYLSoil(on: root)
        addAYLCloth(on: root)
        addAYLBase(on: root)
        addAYLShadow(on: root)
        polishSoftNumnahMossCrestMaterials(on: root)
    }

    private static func addAYLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumnahMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYLStems(on root: SCNNode) {
        if root.childNode(withName: "htAYLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumnahMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumnahMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYLBees(on root: SCNNode) {
        if root.childNode(withName: "htAYLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumnahMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYLDew(on root: SCNNode) {
        if root.childNode(withName: "htAYLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumnahMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYLGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumnahMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumnahMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYLStone(on root: SCNNode) {
        if root.childNode(withName: "htAYLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumnahMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYLSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumnahMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYLCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumnahMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYLBase(on root: SCNNode) {
        if root.childNode(withName: "htAYLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumnahMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYLShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumnahMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumnahMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
