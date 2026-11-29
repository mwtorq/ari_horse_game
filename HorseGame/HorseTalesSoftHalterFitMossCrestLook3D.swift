import SceneKit
import UIKit

/// Soft HT SoftHalterFitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterFitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSGBlooms(on: root)
        addHSGStems(on: root)
        addHSGLeaves(on: root)
        addHSGBees(on: root)
        addHSGDew(on: root)
        addHSGGrass(on: root)
        addHSGButterfly(on: root)
        addHSGStone(on: root)
        addHSGSoil(on: root)
        addHSGCloth(on: root)
        addHSGBase(on: root)
        addHSGShadow(on: root)
        polishSoftHalterFitMossCrestMaterials(on: root)
    }

    private static func addHSGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterFitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSGStems(on root: SCNNode) {
        if root.childNode(withName: "htHSGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterFitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterFitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSGBees(on root: SCNNode) {
        if root.childNode(withName: "htHSGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterFitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSGDew(on root: SCNNode) {
        if root.childNode(withName: "htHSGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterFitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterFitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterFitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSGStone(on root: SCNNode) {
        if root.childNode(withName: "htHSGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterFitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHalterFitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHalterFitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSGBase(on root: SCNNode) {
        if root.childNode(withName: "htHSGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHalterFitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHalterFitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterFitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
