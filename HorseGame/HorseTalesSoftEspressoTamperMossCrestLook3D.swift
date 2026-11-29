import SceneKit
import UIKit

/// Soft HT SoftEspressoTamperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEspressoTamperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWGBlooms(on: root)
        addDWGStems(on: root)
        addDWGLeaves(on: root)
        addDWGBees(on: root)
        addDWGDew(on: root)
        addDWGGrass(on: root)
        addDWGButterfly(on: root)
        addDWGStone(on: root)
        addDWGSoil(on: root)
        addDWGCloth(on: root)
        addDWGBase(on: root)
        addDWGShadow(on: root)
        polishSoftEspressoTamperMossCrestMaterials(on: root)
    }

    private static func addDWGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEspressoTamperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWGStems(on root: SCNNode) {
        if root.childNode(withName: "htDWGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEspressoTamperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEspressoTamperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWGBees(on root: SCNNode) {
        if root.childNode(withName: "htDWGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEspressoTamperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWGDew(on root: SCNNode) {
        if root.childNode(withName: "htDWGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEspressoTamperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWGGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEspressoTamperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEspressoTamperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWGStone(on root: SCNNode) {
        if root.childNode(withName: "htDWGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEspressoTamperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWGSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEspressoTamperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWGCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEspressoTamperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWGBase(on root: SCNNode) {
        if root.childNode(withName: "htDWGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEspressoTamperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWGShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEspressoTamperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEspressoTamperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
