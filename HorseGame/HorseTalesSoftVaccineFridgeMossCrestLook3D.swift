import SceneKit
import UIKit

/// Soft HT SoftVaccineFridgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVaccineFridgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDGBlooms(on: root)
        addGDGStems(on: root)
        addGDGLeaves(on: root)
        addGDGBees(on: root)
        addGDGDew(on: root)
        addGDGGrass(on: root)
        addGDGButterfly(on: root)
        addGDGStone(on: root)
        addGDGSoil(on: root)
        addGDGCloth(on: root)
        addGDGBase(on: root)
        addGDGShadow(on: root)
        polishSoftVaccineFridgeMossCrestMaterials(on: root)
    }

    private static func addGDGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softVaccineFridgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDGStems(on root: SCNNode) {
        if root.childNode(withName: "htGDGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softVaccineFridgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softVaccineFridgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDGBees(on root: SCNNode) {
        if root.childNode(withName: "htGDGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softVaccineFridgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDGDew(on root: SCNNode) {
        if root.childNode(withName: "htGDGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softVaccineFridgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softVaccineFridgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softVaccineFridgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDGStone(on root: SCNNode) {
        if root.childNode(withName: "htGDGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softVaccineFridgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVaccineFridgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVaccineFridgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDGBase(on root: SCNNode) {
        if root.childNode(withName: "htGDGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVaccineFridgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVaccineFridgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVaccineFridgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
