import SceneKit
import UIKit

/// Soft HT SoftNumberPunchSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberPunchSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFGBlooms(on: root)
        addEFGStems(on: root)
        addEFGLeaves(on: root)
        addEFGBees(on: root)
        addEFGDew(on: root)
        addEFGGrass(on: root)
        addEFGButterfly(on: root)
        addEFGStone(on: root)
        addEFGSoil(on: root)
        addEFGCloth(on: root)
        addEFGBase(on: root)
        addEFGShadow(on: root)
        polishSoftNumberPunchSetMossCrestMaterials(on: root)
    }

    private static func addEFGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberPunchSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFGStems(on root: SCNNode) {
        if root.childNode(withName: "htEFGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberPunchSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberPunchSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFGBees(on root: SCNNode) {
        if root.childNode(withName: "htEFGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberPunchSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFGDew(on root: SCNNode) {
        if root.childNode(withName: "htEFGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberPunchSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberPunchSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberPunchSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFGStone(on root: SCNNode) {
        if root.childNode(withName: "htEFGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberPunchSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNumberPunchSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNumberPunchSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFGBase(on root: SCNNode) {
        if root.childNode(withName: "htEFGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNumberPunchSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNumberPunchSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberPunchSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
