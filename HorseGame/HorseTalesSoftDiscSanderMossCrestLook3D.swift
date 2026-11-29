import SceneKit
import UIKit

/// Soft HT SoftDiscSanderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiscSanderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJGBlooms(on: root)
        addDJGStems(on: root)
        addDJGLeaves(on: root)
        addDJGBees(on: root)
        addDJGDew(on: root)
        addDJGGrass(on: root)
        addDJGButterfly(on: root)
        addDJGStone(on: root)
        addDJGSoil(on: root)
        addDJGCloth(on: root)
        addDJGBase(on: root)
        addDJGShadow(on: root)
        polishSoftDiscSanderMossCrestMaterials(on: root)
    }

    private static func addDJGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJGBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiscSanderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJGStems(on root: SCNNode) {
        if root.childNode(withName: "htDJGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJGStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiscSanderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJGLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiscSanderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJGBees(on root: SCNNode) {
        if root.childNode(withName: "htDJGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJGBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiscSanderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJGDew(on root: SCNNode) {
        if root.childNode(withName: "htDJGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJGDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiscSanderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJGGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiscSanderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJGButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiscSanderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJGStone(on root: SCNNode) {
        if root.childNode(withName: "htDJGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJGStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiscSanderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJGSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiscSanderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJGCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiscSanderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJGBase(on root: SCNNode) {
        if root.childNode(withName: "htDJGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJGBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiscSanderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJGShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiscSanderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiscSanderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
