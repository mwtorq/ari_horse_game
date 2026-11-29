import SceneKit
import UIKit

/// Soft HT SoftChickenOfWoodsCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChickenOfWoodsCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCoyBlooms(on: root)
        addCoyStems(on: root)
        addCoyLeaves(on: root)
        addCoyBees(on: root)
        addCoyDew(on: root)
        addCoyGrass(on: root)
        addCoyButterfly(on: root)
        addCoyStone(on: root)
        addCoySoil(on: root)
        addCoyCloth(on: root)
        addCoyBase(on: root)
        addCoyShadow(on: root)
        polishSoftChickenOfWoodsCrestMaterials(on: root)
    }

    private static func addCoyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCoyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoyBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softChickenOfWoodsCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCoyStems(on root: SCNNode) {
        if root.childNode(withName: "htCoyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoyStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softChickenOfWoodsCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCoyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCoyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoyLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softChickenOfWoodsCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCoyBees(on root: SCNNode) {
        if root.childNode(withName: "htCoyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoyBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softChickenOfWoodsCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCoyDew(on root: SCNNode) {
        if root.childNode(withName: "htCoyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoyDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softChickenOfWoodsCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCoyGrass(on root: SCNNode) {
        if root.childNode(withName: "htCoyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoyGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softChickenOfWoodsCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCoyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCoyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoyButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softChickenOfWoodsCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCoyStone(on root: SCNNode) {
        if root.childNode(withName: "htCoyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoyStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softChickenOfWoodsCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCoySoil(on root: SCNNode) {
        if root.childNode(withName: "htCoySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoySoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChickenOfWoodsCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCoyCloth(on root: SCNNode) {
        if root.childNode(withName: "htCoyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoyCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChickenOfWoodsCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCoyBase(on root: SCNNode) {
        if root.childNode(withName: "htCoyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoyBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChickenOfWoodsCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCoyShadow(on root: SCNNode) {
        if root.childNode(withName: "htCoyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCoyShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChickenOfWoodsCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChickenOfWoodsCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
