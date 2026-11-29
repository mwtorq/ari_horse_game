import SceneKit
import UIKit

/// Soft HT SoftShaftFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGKBlooms(on: root)
        addKGKStems(on: root)
        addKGKLeaves(on: root)
        addKGKBees(on: root)
        addKGKDew(on: root)
        addKGKGrass(on: root)
        addKGKButterfly(on: root)
        addKGKStone(on: root)
        addKGKSoil(on: root)
        addKGKCloth(on: root)
        addKGKBase(on: root)
        addKGKShadow(on: root)
        polishSoftShaftFitBarnMossCrestMaterials(on: root)
    }

    private static func addKGKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGKStems(on root: SCNNode) {
        if root.childNode(withName: "htKGKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGKBees(on root: SCNNode) {
        if root.childNode(withName: "htKGKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGKDew(on root: SCNNode) {
        if root.childNode(withName: "htKGKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGKGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGKStone(on root: SCNNode) {
        if root.childNode(withName: "htKGKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGKSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShaftFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGKCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShaftFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGKBase(on root: SCNNode) {
        if root.childNode(withName: "htKGKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShaftFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGKShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShaftFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
