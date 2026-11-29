import SceneKit
import UIKit

/// Soft HT SoftPortablePanelBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPortablePanelBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVGBlooms(on: root)
        addFVGStems(on: root)
        addFVGLeaves(on: root)
        addFVGBees(on: root)
        addFVGDew(on: root)
        addFVGGrass(on: root)
        addFVGButterfly(on: root)
        addFVGStone(on: root)
        addFVGSoil(on: root)
        addFVGCloth(on: root)
        addFVGBase(on: root)
        addFVGShadow(on: root)
        polishSoftPortablePanelBarnMossCrestMaterials(on: root)
    }

    private static func addFVGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPortablePanelBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVGStems(on root: SCNNode) {
        if root.childNode(withName: "htFVGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPortablePanelBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPortablePanelBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVGBees(on root: SCNNode) {
        if root.childNode(withName: "htFVGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPortablePanelBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVGDew(on root: SCNNode) {
        if root.childNode(withName: "htFVGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPortablePanelBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPortablePanelBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPortablePanelBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVGStone(on root: SCNNode) {
        if root.childNode(withName: "htFVGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPortablePanelBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPortablePanelBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPortablePanelBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVGBase(on root: SCNNode) {
        if root.childNode(withName: "htFVGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPortablePanelBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPortablePanelBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPortablePanelBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
