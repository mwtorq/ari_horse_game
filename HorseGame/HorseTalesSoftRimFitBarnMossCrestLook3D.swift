import SceneKit
import UIKit

/// Soft HT SoftRimFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHQBlooms(on: root)
        addKHQStems(on: root)
        addKHQLeaves(on: root)
        addKHQBees(on: root)
        addKHQDew(on: root)
        addKHQGrass(on: root)
        addKHQButterfly(on: root)
        addKHQStone(on: root)
        addKHQSoil(on: root)
        addKHQCloth(on: root)
        addKHQBase(on: root)
        addKHQShadow(on: root)
        polishSoftRimFitBarnMossCrestMaterials(on: root)
    }

    private static func addKHQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHQStems(on root: SCNNode) {
        if root.childNode(withName: "htKHQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHQBees(on root: SCNNode) {
        if root.childNode(withName: "htKHQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHQDew(on root: SCNNode) {
        if root.childNode(withName: "htKHQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHQGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHQStone(on root: SCNNode) {
        if root.childNode(withName: "htKHQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHQSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRimFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHQCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRimFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHQBase(on root: SCNNode) {
        if root.childNode(withName: "htKHQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRimFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHQShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRimFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
