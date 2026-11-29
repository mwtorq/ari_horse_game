import SceneKit
import UIKit

/// Soft HT SoftBootLegPairMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegPairMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTNBlooms(on: root)
        addHTNStems(on: root)
        addHTNLeaves(on: root)
        addHTNBees(on: root)
        addHTNDew(on: root)
        addHTNGrass(on: root)
        addHTNButterfly(on: root)
        addHTNStone(on: root)
        addHTNSoil(on: root)
        addHTNCloth(on: root)
        addHTNBase(on: root)
        addHTNShadow(on: root)
        polishSoftBootLegPairMossCrestMaterials(on: root)
    }

    private static func addHTNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegPairMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTNStems(on root: SCNNode) {
        if root.childNode(withName: "htHTNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegPairMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegPairMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTNBees(on root: SCNNode) {
        if root.childNode(withName: "htHTNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegPairMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTNDew(on root: SCNNode) {
        if root.childNode(withName: "htHTNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegPairMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegPairMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegPairMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTNStone(on root: SCNNode) {
        if root.childNode(withName: "htHTNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegPairMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootLegPairMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootLegPairMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTNBase(on root: SCNNode) {
        if root.childNode(withName: "htHTNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootLegPairMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootLegPairMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegPairMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
