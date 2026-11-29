import SceneKit
import UIKit

/// Soft HT SoftSealFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKGBlooms(on: root)
        addJKGStems(on: root)
        addJKGLeaves(on: root)
        addJKGBees(on: root)
        addJKGDew(on: root)
        addJKGGrass(on: root)
        addJKGButterfly(on: root)
        addJKGStone(on: root)
        addJKGSoil(on: root)
        addJKGCloth(on: root)
        addJKGBase(on: root)
        addJKGShadow(on: root)
        polishSoftSealFitBarnMossCrestMaterials(on: root)
    }

    private static func addJKGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKGStems(on root: SCNNode) {
        if root.childNode(withName: "htJKGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKGBees(on root: SCNNode) {
        if root.childNode(withName: "htJKGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKGDew(on root: SCNNode) {
        if root.childNode(withName: "htJKGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKGStone(on root: SCNNode) {
        if root.childNode(withName: "htJKGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSealFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSealFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKGBase(on root: SCNNode) {
        if root.childNode(withName: "htJKGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSealFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSealFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
