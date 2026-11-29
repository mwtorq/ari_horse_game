import SceneKit
import UIKit

/// Soft HT SoftBodyFillerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBodyFillerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPGBlooms(on: root)
        addEPGStems(on: root)
        addEPGLeaves(on: root)
        addEPGBees(on: root)
        addEPGDew(on: root)
        addEPGGrass(on: root)
        addEPGButterfly(on: root)
        addEPGStone(on: root)
        addEPGSoil(on: root)
        addEPGCloth(on: root)
        addEPGBase(on: root)
        addEPGShadow(on: root)
        polishSoftBodyFillerMossCrestMaterials(on: root)
    }

    private static func addEPGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBodyFillerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPGStems(on root: SCNNode) {
        if root.childNode(withName: "htEPGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBodyFillerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBodyFillerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPGBees(on root: SCNNode) {
        if root.childNode(withName: "htEPGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBodyFillerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPGDew(on root: SCNNode) {
        if root.childNode(withName: "htEPGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBodyFillerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPGGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBodyFillerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBodyFillerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPGStone(on root: SCNNode) {
        if root.childNode(withName: "htEPGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBodyFillerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPGSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBodyFillerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPGCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBodyFillerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPGBase(on root: SCNNode) {
        if root.childNode(withName: "htEPGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBodyFillerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPGShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBodyFillerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBodyFillerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
