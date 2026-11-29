import SceneKit
import UIKit

/// Soft HT SoftChampionRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBGBlooms(on: root)
        addJBGStems(on: root)
        addJBGLeaves(on: root)
        addJBGBees(on: root)
        addJBGDew(on: root)
        addJBGGrass(on: root)
        addJBGButterfly(on: root)
        addJBGStone(on: root)
        addJBGSoil(on: root)
        addJBGCloth(on: root)
        addJBGBase(on: root)
        addJBGShadow(on: root)
        polishSoftChampionRedBarnMossCrestMaterials(on: root)
    }

    private static func addJBGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBGStems(on root: SCNNode) {
        if root.childNode(withName: "htJBGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBGBees(on root: SCNNode) {
        if root.childNode(withName: "htJBGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBGDew(on root: SCNNode) {
        if root.childNode(withName: "htJBGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBGStone(on root: SCNNode) {
        if root.childNode(withName: "htJBGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChampionRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChampionRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBGBase(on root: SCNNode) {
        if root.childNode(withName: "htJBGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChampionRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChampionRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
