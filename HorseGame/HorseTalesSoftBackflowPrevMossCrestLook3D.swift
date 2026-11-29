import SceneKit
import UIKit

/// Soft HT SoftBackflowPrevMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBackflowPrevMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNGBlooms(on: root)
        addDNGStems(on: root)
        addDNGLeaves(on: root)
        addDNGBees(on: root)
        addDNGDew(on: root)
        addDNGGrass(on: root)
        addDNGButterfly(on: root)
        addDNGStone(on: root)
        addDNGSoil(on: root)
        addDNGCloth(on: root)
        addDNGBase(on: root)
        addDNGShadow(on: root)
        polishSoftBackflowPrevMossCrestMaterials(on: root)
    }

    private static func addDNGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBackflowPrevMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNGStems(on root: SCNNode) {
        if root.childNode(withName: "htDNGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBackflowPrevMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBackflowPrevMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNGBees(on root: SCNNode) {
        if root.childNode(withName: "htDNGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBackflowPrevMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNGDew(on root: SCNNode) {
        if root.childNode(withName: "htDNGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBackflowPrevMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBackflowPrevMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBackflowPrevMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNGStone(on root: SCNNode) {
        if root.childNode(withName: "htDNGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBackflowPrevMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBackflowPrevMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBackflowPrevMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNGBase(on root: SCNNode) {
        if root.childNode(withName: "htDNGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBackflowPrevMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBackflowPrevMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBackflowPrevMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
