import SceneKit
import UIKit

/// Soft HT SoftRimPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIGBlooms(on: root)
        addKIGStems(on: root)
        addKIGLeaves(on: root)
        addKIGBees(on: root)
        addKIGDew(on: root)
        addKIGGrass(on: root)
        addKIGButterfly(on: root)
        addKIGStone(on: root)
        addKIGSoil(on: root)
        addKIGCloth(on: root)
        addKIGBase(on: root)
        addKIGShadow(on: root)
        polishSoftRimPinBarnMossCrestMaterials(on: root)
    }

    private static func addKIGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIGStems(on root: SCNNode) {
        if root.childNode(withName: "htKIGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIGBees(on root: SCNNode) {
        if root.childNode(withName: "htKIGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIGDew(on root: SCNNode) {
        if root.childNode(withName: "htKIGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIGGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIGStone(on root: SCNNode) {
        if root.childNode(withName: "htKIGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIGSoil(on root: SCNNode) {
        if root.childNode(withName: "htKIGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRimPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIGCloth(on root: SCNNode) {
        if root.childNode(withName: "htKIGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRimPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIGBase(on root: SCNNode) {
        if root.childNode(withName: "htKIGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRimPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIGShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRimPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
