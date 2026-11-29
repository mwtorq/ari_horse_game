import SceneKit
import UIKit

/// Soft HT SoftCultureSwabMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCultureSwabMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLGBlooms(on: root)
        addCLGStems(on: root)
        addCLGLeaves(on: root)
        addCLGBees(on: root)
        addCLGDew(on: root)
        addCLGGrass(on: root)
        addCLGButterfly(on: root)
        addCLGStone(on: root)
        addCLGSoil(on: root)
        addCLGCloth(on: root)
        addCLGBase(on: root)
        addCLGShadow(on: root)
        polishSoftCultureSwabMossCrestMaterials(on: root)
    }

    private static func addCLGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLGBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCultureSwabMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLGStems(on root: SCNNode) {
        if root.childNode(withName: "htCLGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLGStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCultureSwabMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLGLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCultureSwabMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLGBees(on root: SCNNode) {
        if root.childNode(withName: "htCLGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLGBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCultureSwabMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLGDew(on root: SCNNode) {
        if root.childNode(withName: "htCLGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLGDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCultureSwabMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLGGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCultureSwabMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLGButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCultureSwabMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLGStone(on root: SCNNode) {
        if root.childNode(withName: "htCLGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLGStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCultureSwabMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLGSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCultureSwabMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLGCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCultureSwabMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLGBase(on root: SCNNode) {
        if root.childNode(withName: "htCLGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLGBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCultureSwabMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLGShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCultureSwabMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCultureSwabMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
