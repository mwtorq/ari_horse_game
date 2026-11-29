import SceneKit
import UIKit

/// Soft HT SoftHeatLampBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeatLampBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIGBlooms(on: root)
        addGIGStems(on: root)
        addGIGLeaves(on: root)
        addGIGBees(on: root)
        addGIGDew(on: root)
        addGIGGrass(on: root)
        addGIGButterfly(on: root)
        addGIGStone(on: root)
        addGIGSoil(on: root)
        addGIGCloth(on: root)
        addGIGBase(on: root)
        addGIGShadow(on: root)
        polishSoftHeatLampBarnMossCrestMaterials(on: root)
    }

    private static func addGIGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeatLampBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIGStems(on root: SCNNode) {
        if root.childNode(withName: "htGIGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeatLampBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeatLampBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIGBees(on root: SCNNode) {
        if root.childNode(withName: "htGIGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeatLampBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIGDew(on root: SCNNode) {
        if root.childNode(withName: "htGIGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeatLampBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeatLampBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeatLampBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIGStone(on root: SCNNode) {
        if root.childNode(withName: "htGIGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeatLampBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGIGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHeatLampBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGIGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHeatLampBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIGBase(on root: SCNNode) {
        if root.childNode(withName: "htGIGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHeatLampBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHeatLampBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeatLampBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
