import SceneKit
import UIKit

/// Soft HT SoftBarnAirPurifierMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnAirPurifierMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQGBlooms(on: root)
        addGQGStems(on: root)
        addGQGLeaves(on: root)
        addGQGBees(on: root)
        addGQGDew(on: root)
        addGQGGrass(on: root)
        addGQGButterfly(on: root)
        addGQGStone(on: root)
        addGQGSoil(on: root)
        addGQGCloth(on: root)
        addGQGBase(on: root)
        addGQGShadow(on: root)
        polishSoftBarnAirPurifierMossCrestMaterials(on: root)
    }

    private static func addGQGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnAirPurifierMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQGStems(on root: SCNNode) {
        if root.childNode(withName: "htGQGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnAirPurifierMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnAirPurifierMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQGBees(on root: SCNNode) {
        if root.childNode(withName: "htGQGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnAirPurifierMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQGDew(on root: SCNNode) {
        if root.childNode(withName: "htGQGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnAirPurifierMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnAirPurifierMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnAirPurifierMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQGStone(on root: SCNNode) {
        if root.childNode(withName: "htGQGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnAirPurifierMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnAirPurifierMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnAirPurifierMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQGBase(on root: SCNNode) {
        if root.childNode(withName: "htGQGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnAirPurifierMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnAirPurifierMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnAirPurifierMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
