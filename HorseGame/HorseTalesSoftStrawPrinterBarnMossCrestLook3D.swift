import SceneKit
import UIKit

/// Soft HT SoftStrawPrinterBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrawPrinterBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCGBlooms(on: root)
        addGCGStems(on: root)
        addGCGLeaves(on: root)
        addGCGBees(on: root)
        addGCGDew(on: root)
        addGCGGrass(on: root)
        addGCGButterfly(on: root)
        addGCGStone(on: root)
        addGCGSoil(on: root)
        addGCGCloth(on: root)
        addGCGBase(on: root)
        addGCGShadow(on: root)
        polishSoftStrawPrinterBarnMossCrestMaterials(on: root)
    }

    private static func addGCGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrawPrinterBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCGStems(on root: SCNNode) {
        if root.childNode(withName: "htGCGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrawPrinterBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrawPrinterBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCGBees(on root: SCNNode) {
        if root.childNode(withName: "htGCGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrawPrinterBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCGDew(on root: SCNNode) {
        if root.childNode(withName: "htGCGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrawPrinterBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrawPrinterBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrawPrinterBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCGStone(on root: SCNNode) {
        if root.childNode(withName: "htGCGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrawPrinterBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrawPrinterBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrawPrinterBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCGBase(on root: SCNNode) {
        if root.childNode(withName: "htGCGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrawPrinterBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrawPrinterBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrawPrinterBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
