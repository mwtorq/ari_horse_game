import SceneKit
import UIKit

/// Soft HT SoftWashRackHotMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackHotMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGGBlooms(on: root)
        addHGGStems(on: root)
        addHGGLeaves(on: root)
        addHGGBees(on: root)
        addHGGDew(on: root)
        addHGGGrass(on: root)
        addHGGButterfly(on: root)
        addHGGStone(on: root)
        addHGGSoil(on: root)
        addHGGCloth(on: root)
        addHGGBase(on: root)
        addHGGShadow(on: root)
        polishSoftWashRackHotMossCrestMaterials(on: root)
    }

    private static func addHGGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackHotMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGGStems(on root: SCNNode) {
        if root.childNode(withName: "htHGGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackHotMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackHotMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGGBees(on root: SCNNode) {
        if root.childNode(withName: "htHGGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackHotMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGGDew(on root: SCNNode) {
        if root.childNode(withName: "htHGGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackHotMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackHotMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackHotMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGGStone(on root: SCNNode) {
        if root.childNode(withName: "htHGGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackHotMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackHotMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackHotMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGGBase(on root: SCNNode) {
        if root.childNode(withName: "htHGGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackHotMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackHotMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackHotMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
