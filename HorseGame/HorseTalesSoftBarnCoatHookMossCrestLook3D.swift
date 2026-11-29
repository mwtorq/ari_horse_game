import SceneKit
import UIKit

/// Soft HT SoftBarnCoatHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnCoatHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPGBlooms(on: root)
        addGPGStems(on: root)
        addGPGLeaves(on: root)
        addGPGBees(on: root)
        addGPGDew(on: root)
        addGPGGrass(on: root)
        addGPGButterfly(on: root)
        addGPGStone(on: root)
        addGPGSoil(on: root)
        addGPGCloth(on: root)
        addGPGBase(on: root)
        addGPGShadow(on: root)
        polishSoftBarnCoatHookMossCrestMaterials(on: root)
    }

    private static func addGPGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnCoatHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPGStems(on root: SCNNode) {
        if root.childNode(withName: "htGPGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnCoatHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnCoatHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPGBees(on root: SCNNode) {
        if root.childNode(withName: "htGPGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnCoatHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPGDew(on root: SCNNode) {
        if root.childNode(withName: "htGPGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnCoatHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnCoatHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnCoatHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPGStone(on root: SCNNode) {
        if root.childNode(withName: "htGPGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnCoatHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnCoatHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnCoatHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPGBase(on root: SCNNode) {
        if root.childNode(withName: "htGPGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnCoatHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnCoatHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnCoatHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
