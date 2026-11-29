import SceneKit
import UIKit

/// Soft HT SoftNumberThreeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberThreeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINGBlooms(on: root)
        addINGStems(on: root)
        addINGLeaves(on: root)
        addINGBees(on: root)
        addINGDew(on: root)
        addINGGrass(on: root)
        addINGButterfly(on: root)
        addINGStone(on: root)
        addINGSoil(on: root)
        addINGCloth(on: root)
        addINGBase(on: root)
        addINGShadow(on: root)
        polishSoftNumberThreeBarnMossCrestMaterials(on: root)
    }

    private static func addINGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberThreeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINGStems(on root: SCNNode) {
        if root.childNode(withName: "htINGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberThreeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberThreeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINGBees(on root: SCNNode) {
        if root.childNode(withName: "htINGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberThreeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINGDew(on root: SCNNode) {
        if root.childNode(withName: "htINGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberThreeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINGGrass(on root: SCNNode) {
        if root.childNode(withName: "htINGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberThreeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberThreeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINGStone(on root: SCNNode) {
        if root.childNode(withName: "htINGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberThreeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINGSoil(on root: SCNNode) {
        if root.childNode(withName: "htINGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNumberThreeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINGCloth(on root: SCNNode) {
        if root.childNode(withName: "htINGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNumberThreeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINGBase(on root: SCNNode) {
        if root.childNode(withName: "htINGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNumberThreeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINGShadow(on root: SCNNode) {
        if root.childNode(withName: "htINGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNumberThreeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberThreeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
