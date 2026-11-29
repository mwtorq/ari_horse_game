import SceneKit
import UIKit

/// Soft HT SoftReinsLacedRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinsLacedRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMGBlooms(on: root)
        addGMGStems(on: root)
        addGMGLeaves(on: root)
        addGMGBees(on: root)
        addGMGDew(on: root)
        addGMGGrass(on: root)
        addGMGButterfly(on: root)
        addGMGStone(on: root)
        addGMGSoil(on: root)
        addGMGCloth(on: root)
        addGMGBase(on: root)
        addGMGShadow(on: root)
        polishSoftReinsLacedRaceMossCrestMaterials(on: root)
    }

    private static func addGMGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinsLacedRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMGStems(on root: SCNNode) {
        if root.childNode(withName: "htGMGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinsLacedRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinsLacedRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMGBees(on root: SCNNode) {
        if root.childNode(withName: "htGMGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinsLacedRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMGDew(on root: SCNNode) {
        if root.childNode(withName: "htGMGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinsLacedRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinsLacedRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinsLacedRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMGStone(on root: SCNNode) {
        if root.childNode(withName: "htGMGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinsLacedRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinsLacedRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinsLacedRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMGBase(on root: SCNNode) {
        if root.childNode(withName: "htGMGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinsLacedRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinsLacedRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinsLacedRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
