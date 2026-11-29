import SceneKit
import UIKit

/// Soft HT SoftDishTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDishTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYFBlooms(on: root)
        addDYFStems(on: root)
        addDYFLeaves(on: root)
        addDYFBees(on: root)
        addDYFDew(on: root)
        addDYFGrass(on: root)
        addDYFButterfly(on: root)
        addDYFStone(on: root)
        addDYFSoil(on: root)
        addDYFCloth(on: root)
        addDYFBase(on: root)
        addDYFShadow(on: root)
        polishSoftDishTowelMossCrestMaterials(on: root)
    }

    private static func addDYFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDishTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYFStems(on root: SCNNode) {
        if root.childNode(withName: "htDYFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDishTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDishTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYFBees(on root: SCNNode) {
        if root.childNode(withName: "htDYFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDishTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYFDew(on root: SCNNode) {
        if root.childNode(withName: "htDYFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDishTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDishTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDishTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYFStone(on root: SCNNode) {
        if root.childNode(withName: "htDYFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDishTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDishTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDishTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYFBase(on root: SCNNode) {
        if root.childNode(withName: "htDYFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDishTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDishTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDishTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
