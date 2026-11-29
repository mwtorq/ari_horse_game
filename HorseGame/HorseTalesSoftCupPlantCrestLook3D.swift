import SceneKit
import UIKit

/// Soft HT SoftCupPlantCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupPlantCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCpxBlooms(on: root)
        addCpxStems(on: root)
        addCpxLeaves(on: root)
        addCpxBees(on: root)
        addCpxDew(on: root)
        addCpxGrass(on: root)
        addCpxButterfly(on: root)
        addCpxStone(on: root)
        addCpxSoil(on: root)
        addCpxCloth(on: root)
        addCpxBase(on: root)
        addCpxShadow(on: root)
        polishSoftCupPlantCrestMaterials(on: root)
    }

    private static func addCpxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCpxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpxBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupPlantCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpxStems(on root: SCNNode) {
        if root.childNode(withName: "htCpxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpxStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupPlantCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCpxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpxLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupPlantCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCpxBees(on root: SCNNode) {
        if root.childNode(withName: "htCpxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpxBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupPlantCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpxDew(on root: SCNNode) {
        if root.childNode(withName: "htCpxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpxDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupPlantCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCpxGrass(on root: SCNNode) {
        if root.childNode(withName: "htCpxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpxGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupPlantCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCpxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCpxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpxButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupPlantCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpxStone(on root: SCNNode) {
        if root.childNode(withName: "htCpxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpxStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupPlantCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpxSoil(on root: SCNNode) {
        if root.childNode(withName: "htCpxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpxSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupPlantCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpxCloth(on root: SCNNode) {
        if root.childNode(withName: "htCpxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpxCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupPlantCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpxBase(on root: SCNNode) {
        if root.childNode(withName: "htCpxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpxBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupPlantCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpxShadow(on root: SCNNode) {
        if root.childNode(withName: "htCpxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpxShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCupPlantCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupPlantCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
