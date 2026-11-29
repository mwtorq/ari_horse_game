import SceneKit
import UIKit

/// Soft HT SoftStallKitWaterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitWaterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJGBlooms(on: root)
        addHJGStems(on: root)
        addHJGLeaves(on: root)
        addHJGBees(on: root)
        addHJGDew(on: root)
        addHJGGrass(on: root)
        addHJGButterfly(on: root)
        addHJGStone(on: root)
        addHJGSoil(on: root)
        addHJGCloth(on: root)
        addHJGBase(on: root)
        addHJGShadow(on: root)
        polishSoftStallKitWaterMossCrestMaterials(on: root)
    }

    private static func addHJGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitWaterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJGStems(on root: SCNNode) {
        if root.childNode(withName: "htHJGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitWaterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitWaterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJGBees(on root: SCNNode) {
        if root.childNode(withName: "htHJGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitWaterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJGDew(on root: SCNNode) {
        if root.childNode(withName: "htHJGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitWaterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitWaterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitWaterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJGStone(on root: SCNNode) {
        if root.childNode(withName: "htHJGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitWaterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStallKitWaterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStallKitWaterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJGBase(on root: SCNNode) {
        if root.childNode(withName: "htHJGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStallKitWaterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStallKitWaterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitWaterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
