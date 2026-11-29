import SceneKit
import UIKit

/// Soft HT SoftEggFossilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEggFossilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCmjBlooms(on: root)
        addCmjStems(on: root)
        addCmjLeaves(on: root)
        addCmjBees(on: root)
        addCmjDew(on: root)
        addCmjGrass(on: root)
        addCmjButterfly(on: root)
        addCmjStone(on: root)
        addCmjSoil(on: root)
        addCmjCloth(on: root)
        addCmjBase(on: root)
        addCmjShadow(on: root)
        polishSoftEggFossilMossCrestMaterials(on: root)
    }

    private static func addCmjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCmjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmjBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softEggFossilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmjStems(on root: SCNNode) {
        if root.childNode(withName: "htCmjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmjStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softEggFossilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCmjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmjLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softEggFossilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCmjBees(on root: SCNNode) {
        if root.childNode(withName: "htCmjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmjBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softEggFossilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmjDew(on root: SCNNode) {
        if root.childNode(withName: "htCmjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmjDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softEggFossilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCmjGrass(on root: SCNNode) {
        if root.childNode(withName: "htCmjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmjGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softEggFossilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCmjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCmjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmjButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softEggFossilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmjStone(on root: SCNNode) {
        if root.childNode(withName: "htCmjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmjStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softEggFossilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmjSoil(on root: SCNNode) {
        if root.childNode(withName: "htCmjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmjSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEggFossilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmjCloth(on root: SCNNode) {
        if root.childNode(withName: "htCmjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmjCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEggFossilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmjBase(on root: SCNNode) {
        if root.childNode(withName: "htCmjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmjBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEggFossilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmjShadow(on root: SCNNode) {
        if root.childNode(withName: "htCmjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmjShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEggFossilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEggFossilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
