import SceneKit
import UIKit

/// Soft HT SoftIceSkateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIceSkateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQyjBlooms(on: root)
        addQyjStems(on: root)
        addQyjLeaves(on: root)
        addQyjBees(on: root)
        addQyjDew(on: root)
        addQyjGrass(on: root)
        addQyjButterfly(on: root)
        addQyjStone(on: root)
        addQyjSoil(on: root)
        addQyjCloth(on: root)
        addQyjBase(on: root)
        addQyjShadow(on: root)
        polishSoftIceSkateMossCrestMaterials(on: root)
    }

    private static func addQyjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQyjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyjBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softIceSkateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQyjStems(on root: SCNNode) {
        if root.childNode(withName: "htQyjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyjStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softIceSkateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQyjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQyjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyjLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softIceSkateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQyjBees(on root: SCNNode) {
        if root.childNode(withName: "htQyjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyjBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softIceSkateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQyjDew(on root: SCNNode) {
        if root.childNode(withName: "htQyjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyjDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softIceSkateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQyjGrass(on root: SCNNode) {
        if root.childNode(withName: "htQyjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyjGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softIceSkateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQyjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQyjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyjButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softIceSkateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQyjStone(on root: SCNNode) {
        if root.childNode(withName: "htQyjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyjStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softIceSkateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQyjSoil(on root: SCNNode) {
        if root.childNode(withName: "htQyjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyjSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIceSkateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQyjCloth(on root: SCNNode) {
        if root.childNode(withName: "htQyjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyjCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIceSkateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQyjBase(on root: SCNNode) {
        if root.childNode(withName: "htQyjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyjBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIceSkateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQyjShadow(on root: SCNNode) {
        if root.childNode(withName: "htQyjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyjShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softIceSkateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIceSkateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
