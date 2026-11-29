import SceneKit
import UIKit

/// Soft HT SoftRoseHipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoseHipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKlwBlooms(on: root)
        addKlwStems(on: root)
        addKlwLeaves(on: root)
        addKlwBees(on: root)
        addKlwDew(on: root)
        addKlwGrass(on: root)
        addKlwButterfly(on: root)
        addKlwStone(on: root)
        addKlwSoil(on: root)
        addKlwCloth(on: root)
        addKlwBase(on: root)
        addKlwShadow(on: root)
        polishSoftRoseHipMossCrestMaterials(on: root)
    }

    private static func addKlwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKlwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKlwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoseHipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKlwStems(on root: SCNNode) {
        if root.childNode(withName: "htKlwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKlwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoseHipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKlwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKlwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKlwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoseHipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKlwBees(on root: SCNNode) {
        if root.childNode(withName: "htKlwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKlwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoseHipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKlwDew(on root: SCNNode) {
        if root.childNode(withName: "htKlwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKlwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoseHipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKlwGrass(on root: SCNNode) {
        if root.childNode(withName: "htKlwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKlwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoseHipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKlwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKlwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKlwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoseHipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKlwStone(on root: SCNNode) {
        if root.childNode(withName: "htKlwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKlwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoseHipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKlwSoil(on root: SCNNode) {
        if root.childNode(withName: "htKlwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKlwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoseHipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKlwCloth(on root: SCNNode) {
        if root.childNode(withName: "htKlwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKlwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoseHipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKlwBase(on root: SCNNode) {
        if root.childNode(withName: "htKlwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKlwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoseHipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKlwShadow(on root: SCNNode) {
        if root.childNode(withName: "htKlwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKlwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoseHipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoseHipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
