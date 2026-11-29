import SceneKit
import UIKit

/// Soft HT SoftTeaTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeaTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYGBlooms(on: root)
        addDYGStems(on: root)
        addDYGLeaves(on: root)
        addDYGBees(on: root)
        addDYGDew(on: root)
        addDYGGrass(on: root)
        addDYGButterfly(on: root)
        addDYGStone(on: root)
        addDYGSoil(on: root)
        addDYGCloth(on: root)
        addDYGBase(on: root)
        addDYGShadow(on: root)
        polishSoftTeaTowelMossCrestMaterials(on: root)
    }

    private static func addDYGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeaTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYGStems(on root: SCNNode) {
        if root.childNode(withName: "htDYGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeaTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeaTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYGBees(on root: SCNNode) {
        if root.childNode(withName: "htDYGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeaTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYGDew(on root: SCNNode) {
        if root.childNode(withName: "htDYGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeaTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeaTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeaTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYGStone(on root: SCNNode) {
        if root.childNode(withName: "htDYGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeaTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTeaTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTeaTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYGBase(on root: SCNNode) {
        if root.childNode(withName: "htDYGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTeaTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTeaTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeaTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
