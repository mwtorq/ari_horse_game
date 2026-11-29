import SceneKit
import UIKit

/// Soft HT SoftHalterThroatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterThroatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRNBlooms(on: root)
        addHRNStems(on: root)
        addHRNLeaves(on: root)
        addHRNBees(on: root)
        addHRNDew(on: root)
        addHRNGrass(on: root)
        addHRNButterfly(on: root)
        addHRNStone(on: root)
        addHRNSoil(on: root)
        addHRNCloth(on: root)
        addHRNBase(on: root)
        addHRNShadow(on: root)
        polishSoftHalterThroatMossCrestMaterials(on: root)
    }

    private static func addHRNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterThroatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRNStems(on root: SCNNode) {
        if root.childNode(withName: "htHRNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterThroatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterThroatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRNBees(on root: SCNNode) {
        if root.childNode(withName: "htHRNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterThroatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRNDew(on root: SCNNode) {
        if root.childNode(withName: "htHRNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterThroatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterThroatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterThroatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRNStone(on root: SCNNode) {
        if root.childNode(withName: "htHRNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterThroatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHalterThroatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHalterThroatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRNBase(on root: SCNNode) {
        if root.childNode(withName: "htHRNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHalterThroatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHalterThroatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterThroatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
