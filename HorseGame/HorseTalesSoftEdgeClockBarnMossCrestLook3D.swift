import SceneKit
import UIKit

/// Soft HT SoftEdgeClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKGBlooms(on: root)
        addKKGStems(on: root)
        addKKGLeaves(on: root)
        addKKGBees(on: root)
        addKKGDew(on: root)
        addKKGGrass(on: root)
        addKKGButterfly(on: root)
        addKKGStone(on: root)
        addKKGSoil(on: root)
        addKKGCloth(on: root)
        addKKGBase(on: root)
        addKKGShadow(on: root)
        polishSoftEdgeClockBarnMossCrestMaterials(on: root)
    }

    private static func addKKGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKGStems(on root: SCNNode) {
        if root.childNode(withName: "htKKGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKGBees(on root: SCNNode) {
        if root.childNode(withName: "htKKGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKGDew(on root: SCNNode) {
        if root.childNode(withName: "htKKGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKGGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKGStone(on root: SCNNode) {
        if root.childNode(withName: "htKKGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKGSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEdgeClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKGCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEdgeClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKGBase(on root: SCNNode) {
        if root.childNode(withName: "htKKGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEdgeClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKGShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEdgeClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
