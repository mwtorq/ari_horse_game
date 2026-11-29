import SceneKit
import UIKit

/// Soft HT SoftBarnWindowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnWindowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOGBlooms(on: root)
        addGOGStems(on: root)
        addGOGLeaves(on: root)
        addGOGBees(on: root)
        addGOGDew(on: root)
        addGOGGrass(on: root)
        addGOGButterfly(on: root)
        addGOGStone(on: root)
        addGOGSoil(on: root)
        addGOGCloth(on: root)
        addGOGBase(on: root)
        addGOGShadow(on: root)
        polishSoftBarnWindowBarnMossCrestMaterials(on: root)
    }

    private static func addGOGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnWindowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOGStems(on root: SCNNode) {
        if root.childNode(withName: "htGOGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnWindowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnWindowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOGBees(on root: SCNNode) {
        if root.childNode(withName: "htGOGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnWindowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOGDew(on root: SCNNode) {
        if root.childNode(withName: "htGOGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnWindowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnWindowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnWindowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOGStone(on root: SCNNode) {
        if root.childNode(withName: "htGOGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnWindowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnWindowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnWindowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOGBase(on root: SCNNode) {
        if root.childNode(withName: "htGOGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnWindowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnWindowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnWindowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
