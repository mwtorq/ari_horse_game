import SceneKit
import UIKit

/// Soft HT SoftGravyBoatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGravyBoatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXBBlooms(on: root)
        addDXBStems(on: root)
        addDXBLeaves(on: root)
        addDXBBees(on: root)
        addDXBDew(on: root)
        addDXBGrass(on: root)
        addDXBButterfly(on: root)
        addDXBStone(on: root)
        addDXBSoil(on: root)
        addDXBCloth(on: root)
        addDXBBase(on: root)
        addDXBShadow(on: root)
        polishSoftGravyBoatMossCrestMaterials(on: root)
    }

    private static func addDXBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGravyBoatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXBStems(on root: SCNNode) {
        if root.childNode(withName: "htDXBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGravyBoatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGravyBoatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXBBees(on root: SCNNode) {
        if root.childNode(withName: "htDXBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGravyBoatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXBDew(on root: SCNNode) {
        if root.childNode(withName: "htDXBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGravyBoatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGravyBoatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGravyBoatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXBStone(on root: SCNNode) {
        if root.childNode(withName: "htDXBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGravyBoatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGravyBoatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGravyBoatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXBBase(on root: SCNNode) {
        if root.childNode(withName: "htDXBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGravyBoatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGravyBoatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGravyBoatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
