import SceneKit
import UIKit

/// Soft HT SoftThreadWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZGBlooms(on: root)
        addJZGStems(on: root)
        addJZGLeaves(on: root)
        addJZGBees(on: root)
        addJZGDew(on: root)
        addJZGGrass(on: root)
        addJZGButterfly(on: root)
        addJZGStone(on: root)
        addJZGSoil(on: root)
        addJZGCloth(on: root)
        addJZGBase(on: root)
        addJZGShadow(on: root)
        polishSoftThreadWashBarnMossCrestMaterials(on: root)
    }

    private static func addJZGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZGStems(on root: SCNNode) {
        if root.childNode(withName: "htJZGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZGBees(on root: SCNNode) {
        if root.childNode(withName: "htJZGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZGDew(on root: SCNNode) {
        if root.childNode(withName: "htJZGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZGStone(on root: SCNNode) {
        if root.childNode(withName: "htJZGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThreadWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThreadWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZGBase(on root: SCNNode) {
        if root.childNode(withName: "htJZGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThreadWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThreadWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
