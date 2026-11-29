import SceneKit
import UIKit

/// Soft HT SoftRimRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHGBlooms(on: root)
        addKHGStems(on: root)
        addKHGLeaves(on: root)
        addKHGBees(on: root)
        addKHGDew(on: root)
        addKHGGrass(on: root)
        addKHGButterfly(on: root)
        addKHGStone(on: root)
        addKHGSoil(on: root)
        addKHGCloth(on: root)
        addKHGBase(on: root)
        addKHGShadow(on: root)
        polishSoftRimRedBarnMossCrestMaterials(on: root)
    }

    private static func addKHGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHGStems(on root: SCNNode) {
        if root.childNode(withName: "htKHGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHGBees(on root: SCNNode) {
        if root.childNode(withName: "htKHGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHGDew(on root: SCNNode) {
        if root.childNode(withName: "htKHGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHGGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHGStone(on root: SCNNode) {
        if root.childNode(withName: "htKHGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHGSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRimRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHGCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRimRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHGBase(on root: SCNNode) {
        if root.childNode(withName: "htKHGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRimRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHGShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRimRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
