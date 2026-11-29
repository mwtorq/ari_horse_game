import SceneKit
import UIKit

/// Soft HT SoftPlaqueWoodBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueWoodBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYHBlooms(on: root)
        addIYHStems(on: root)
        addIYHLeaves(on: root)
        addIYHBees(on: root)
        addIYHDew(on: root)
        addIYHGrass(on: root)
        addIYHButterfly(on: root)
        addIYHStone(on: root)
        addIYHSoil(on: root)
        addIYHCloth(on: root)
        addIYHBase(on: root)
        addIYHShadow(on: root)
        polishSoftPlaqueWoodBarnMossCrestMaterials(on: root)
    }

    private static func addIYHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueWoodBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYHStems(on root: SCNNode) {
        if root.childNode(withName: "htIYHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueWoodBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueWoodBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYHBees(on root: SCNNode) {
        if root.childNode(withName: "htIYHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueWoodBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYHDew(on root: SCNNode) {
        if root.childNode(withName: "htIYHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueWoodBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueWoodBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueWoodBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYHStone(on root: SCNNode) {
        if root.childNode(withName: "htIYHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueWoodBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlaqueWoodBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlaqueWoodBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYHBase(on root: SCNNode) {
        if root.childNode(withName: "htIYHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlaqueWoodBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlaqueWoodBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueWoodBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
