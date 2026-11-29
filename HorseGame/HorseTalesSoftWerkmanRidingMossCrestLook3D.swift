import SceneKit
import UIKit

/// Soft HT SoftWerkmanRidingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWerkmanRidingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHGBlooms(on: root)
        addCHGStems(on: root)
        addCHGLeaves(on: root)
        addCHGBees(on: root)
        addCHGDew(on: root)
        addCHGGrass(on: root)
        addCHGButterfly(on: root)
        addCHGStone(on: root)
        addCHGSoil(on: root)
        addCHGCloth(on: root)
        addCHGBase(on: root)
        addCHGShadow(on: root)
        polishSoftWerkmanRidingMossCrestMaterials(on: root)
    }

    private static func addCHGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHGBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWerkmanRidingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHGStems(on root: SCNNode) {
        if root.childNode(withName: "htCHGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHGStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWerkmanRidingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHGLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWerkmanRidingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHGBees(on root: SCNNode) {
        if root.childNode(withName: "htCHGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHGBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWerkmanRidingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHGDew(on root: SCNNode) {
        if root.childNode(withName: "htCHGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHGDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWerkmanRidingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHGGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWerkmanRidingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHGButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWerkmanRidingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHGStone(on root: SCNNode) {
        if root.childNode(withName: "htCHGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHGStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWerkmanRidingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHGSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWerkmanRidingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHGCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWerkmanRidingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHGBase(on root: SCNNode) {
        if root.childNode(withName: "htCHGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHGBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWerkmanRidingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHGShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWerkmanRidingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWerkmanRidingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
