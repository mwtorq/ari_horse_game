import SceneKit
import UIKit

/// Soft HT SoftTylopilusCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTylopilusCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTylBlooms(on: root)
        addTylStems(on: root)
        addTylLeaves(on: root)
        addTylBees(on: root)
        addTylDew(on: root)
        addTylGrass(on: root)
        addTylButterfly(on: root)
        addTylStone(on: root)
        addTylSoil(on: root)
        addTylCloth(on: root)
        addTylBase(on: root)
        addTylShadow(on: root)
        polishSoftTylopilusCrestMaterials(on: root)
    }

    private static func addTylBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTylBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTylBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTylopilusCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTylStems(on root: SCNNode) {
        if root.childNode(withName: "htTylStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTylStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTylopilusCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTylLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTylLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTylLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTylopilusCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTylBees(on root: SCNNode) {
        if root.childNode(withName: "htTylBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTylBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTylopilusCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTylDew(on root: SCNNode) {
        if root.childNode(withName: "htTylDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTylDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTylopilusCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTylGrass(on root: SCNNode) {
        if root.childNode(withName: "htTylGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTylGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTylopilusCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTylButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTylButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTylButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTylopilusCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTylStone(on root: SCNNode) {
        if root.childNode(withName: "htTylStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTylStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTylopilusCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTylSoil(on root: SCNNode) {
        if root.childNode(withName: "htTylSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTylSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTylopilusCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTylCloth(on root: SCNNode) {
        if root.childNode(withName: "htTylCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTylCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTylopilusCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTylBase(on root: SCNNode) {
        if root.childNode(withName: "htTylBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTylBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTylopilusCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTylShadow(on root: SCNNode) {
        if root.childNode(withName: "htTylShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTylShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTylopilusCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTylopilusCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
