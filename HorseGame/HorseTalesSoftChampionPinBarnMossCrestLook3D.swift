import SceneKit
import UIKit

/// Soft HT SoftChampionPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCGBlooms(on: root)
        addJCGStems(on: root)
        addJCGLeaves(on: root)
        addJCGBees(on: root)
        addJCGDew(on: root)
        addJCGGrass(on: root)
        addJCGButterfly(on: root)
        addJCGStone(on: root)
        addJCGSoil(on: root)
        addJCGCloth(on: root)
        addJCGBase(on: root)
        addJCGShadow(on: root)
        polishSoftChampionPinBarnMossCrestMaterials(on: root)
    }

    private static func addJCGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCGStems(on root: SCNNode) {
        if root.childNode(withName: "htJCGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCGBees(on root: SCNNode) {
        if root.childNode(withName: "htJCGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCGDew(on root: SCNNode) {
        if root.childNode(withName: "htJCGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCGStone(on root: SCNNode) {
        if root.childNode(withName: "htJCGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampionPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampionPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCGBase(on root: SCNNode) {
        if root.childNode(withName: "htJCGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampionPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampionPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
