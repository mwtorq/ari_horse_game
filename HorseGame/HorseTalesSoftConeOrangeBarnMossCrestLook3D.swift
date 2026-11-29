import SceneKit
import UIKit

/// Soft HT SoftConeOrangeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConeOrangeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNGBlooms(on: root)
        addFNGStems(on: root)
        addFNGLeaves(on: root)
        addFNGBees(on: root)
        addFNGDew(on: root)
        addFNGGrass(on: root)
        addFNGButterfly(on: root)
        addFNGStone(on: root)
        addFNGSoil(on: root)
        addFNGCloth(on: root)
        addFNGBase(on: root)
        addFNGShadow(on: root)
        polishSoftConeOrangeBarnMossCrestMaterials(on: root)
    }

    private static func addFNGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softConeOrangeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNGStems(on root: SCNNode) {
        if root.childNode(withName: "htFNGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softConeOrangeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softConeOrangeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNGBees(on root: SCNNode) {
        if root.childNode(withName: "htFNGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softConeOrangeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNGDew(on root: SCNNode) {
        if root.childNode(withName: "htFNGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softConeOrangeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softConeOrangeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softConeOrangeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNGStone(on root: SCNNode) {
        if root.childNode(withName: "htFNGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softConeOrangeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softConeOrangeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softConeOrangeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNGBase(on root: SCNNode) {
        if root.childNode(withName: "htFNGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softConeOrangeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softConeOrangeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConeOrangeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
