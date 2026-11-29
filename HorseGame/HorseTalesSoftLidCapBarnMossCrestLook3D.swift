import SceneKit
import UIKit

/// Soft HT SoftLidCapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidCapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKAQBlooms(on: root)
        addKAQStems(on: root)
        addKAQLeaves(on: root)
        addKAQBees(on: root)
        addKAQDew(on: root)
        addKAQGrass(on: root)
        addKAQButterfly(on: root)
        addKAQStone(on: root)
        addKAQSoil(on: root)
        addKAQCloth(on: root)
        addKAQBase(on: root)
        addKAQShadow(on: root)
        polishSoftLidCapBarnMossCrestMaterials(on: root)
    }

    private static func addKAQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKAQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidCapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAQStems(on root: SCNNode) {
        if root.childNode(withName: "htKAQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidCapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKAQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidCapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKAQBees(on root: SCNNode) {
        if root.childNode(withName: "htKAQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidCapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAQDew(on root: SCNNode) {
        if root.childNode(withName: "htKAQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidCapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKAQGrass(on root: SCNNode) {
        if root.childNode(withName: "htKAQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidCapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKAQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKAQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidCapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAQStone(on root: SCNNode) {
        if root.childNode(withName: "htKAQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidCapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAQSoil(on root: SCNNode) {
        if root.childNode(withName: "htKAQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLidCapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAQCloth(on root: SCNNode) {
        if root.childNode(withName: "htKAQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLidCapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAQBase(on root: SCNNode) {
        if root.childNode(withName: "htKAQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLidCapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAQShadow(on root: SCNNode) {
        if root.childNode(withName: "htKAQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLidCapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidCapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
