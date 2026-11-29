import SceneKit
import UIKit

/// Soft HT SoftCupPlantMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupPlantMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAhxBlooms(on: root)
        addAhxStems(on: root)
        addAhxLeaves(on: root)
        addAhxBees(on: root)
        addAhxDew(on: root)
        addAhxGrass(on: root)
        addAhxButterfly(on: root)
        addAhxStone(on: root)
        addAhxSoil(on: root)
        addAhxCloth(on: root)
        addAhxBase(on: root)
        addAhxShadow(on: root)
        polishSoftCupPlantMossCrestMaterials(on: root)
    }

    private static func addAhxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAhxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhxBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupPlantMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhxStems(on root: SCNNode) {
        if root.childNode(withName: "htAhxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhxStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupPlantMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAhxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhxLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupPlantMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAhxBees(on root: SCNNode) {
        if root.childNode(withName: "htAhxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhxBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupPlantMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhxDew(on root: SCNNode) {
        if root.childNode(withName: "htAhxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhxDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupPlantMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAhxGrass(on root: SCNNode) {
        if root.childNode(withName: "htAhxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhxGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupPlantMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAhxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAhxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhxButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupPlantMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhxStone(on root: SCNNode) {
        if root.childNode(withName: "htAhxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhxStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupPlantMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhxSoil(on root: SCNNode) {
        if root.childNode(withName: "htAhxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhxSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupPlantMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhxCloth(on root: SCNNode) {
        if root.childNode(withName: "htAhxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhxCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupPlantMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhxBase(on root: SCNNode) {
        if root.childNode(withName: "htAhxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhxBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupPlantMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhxShadow(on root: SCNNode) {
        if root.childNode(withName: "htAhxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhxShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupPlantMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupPlantMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
