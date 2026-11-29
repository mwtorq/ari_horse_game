import SceneKit
import UIKit

/// Soft HT SoftFlexibleShaftMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlexibleShaftMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEGBlooms(on: root)
        addDEGStems(on: root)
        addDEGLeaves(on: root)
        addDEGBees(on: root)
        addDEGDew(on: root)
        addDEGGrass(on: root)
        addDEGButterfly(on: root)
        addDEGStone(on: root)
        addDEGSoil(on: root)
        addDEGCloth(on: root)
        addDEGBase(on: root)
        addDEGShadow(on: root)
        polishSoftFlexibleShaftMossCrestMaterials(on: root)
    }

    private static func addDEGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlexibleShaftMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEGStems(on root: SCNNode) {
        if root.childNode(withName: "htDEGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlexibleShaftMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlexibleShaftMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEGBees(on root: SCNNode) {
        if root.childNode(withName: "htDEGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlexibleShaftMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEGDew(on root: SCNNode) {
        if root.childNode(withName: "htDEGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlexibleShaftMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlexibleShaftMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlexibleShaftMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEGStone(on root: SCNNode) {
        if root.childNode(withName: "htDEGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlexibleShaftMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDEGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlexibleShaftMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDEGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlexibleShaftMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEGBase(on root: SCNNode) {
        if root.childNode(withName: "htDEGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlexibleShaftMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlexibleShaftMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlexibleShaftMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
