import SceneKit
import UIKit

/// Soft HT SoftBuckleWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKPGBlooms(on: root)
        addKPGStems(on: root)
        addKPGLeaves(on: root)
        addKPGBees(on: root)
        addKPGDew(on: root)
        addKPGGrass(on: root)
        addKPGButterfly(on: root)
        addKPGStone(on: root)
        addKPGSoil(on: root)
        addKPGCloth(on: root)
        addKPGBase(on: root)
        addKPGShadow(on: root)
        polishSoftBuckleWashBarnMossCrestMaterials(on: root)
    }

    private static func addKPGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKPGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPGStems(on root: SCNNode) {
        if root.childNode(withName: "htKPGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKPGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKPGBees(on root: SCNNode) {
        if root.childNode(withName: "htKPGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPGDew(on root: SCNNode) {
        if root.childNode(withName: "htKPGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKPGGrass(on root: SCNNode) {
        if root.childNode(withName: "htKPGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKPGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKPGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPGStone(on root: SCNNode) {
        if root.childNode(withName: "htKPGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPGSoil(on root: SCNNode) {
        if root.childNode(withName: "htKPGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckleWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPGCloth(on root: SCNNode) {
        if root.childNode(withName: "htKPGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckleWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPGBase(on root: SCNNode) {
        if root.childNode(withName: "htKPGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckleWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPGShadow(on root: SCNNode) {
        if root.childNode(withName: "htKPGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBuckleWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
