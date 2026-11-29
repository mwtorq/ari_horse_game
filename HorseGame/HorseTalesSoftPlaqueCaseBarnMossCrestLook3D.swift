import SceneKit
import UIKit

/// Soft HT SoftPlaqueCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYGBlooms(on: root)
        addIYGStems(on: root)
        addIYGLeaves(on: root)
        addIYGBees(on: root)
        addIYGDew(on: root)
        addIYGGrass(on: root)
        addIYGButterfly(on: root)
        addIYGStone(on: root)
        addIYGSoil(on: root)
        addIYGCloth(on: root)
        addIYGBase(on: root)
        addIYGShadow(on: root)
        polishSoftPlaqueCaseBarnMossCrestMaterials(on: root)
    }

    private static func addIYGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYGStems(on root: SCNNode) {
        if root.childNode(withName: "htIYGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYGBees(on root: SCNNode) {
        if root.childNode(withName: "htIYGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYGDew(on root: SCNNode) {
        if root.childNode(withName: "htIYGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYGStone(on root: SCNNode) {
        if root.childNode(withName: "htIYGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlaqueCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlaqueCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYGBase(on root: SCNNode) {
        if root.childNode(withName: "htIYGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlaqueCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlaqueCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
