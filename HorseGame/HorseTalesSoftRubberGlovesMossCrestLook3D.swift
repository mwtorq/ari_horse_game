import SceneKit
import UIKit

/// Soft HT SoftRubberGlovesMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRubberGlovesMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXUBlooms(on: root)
        addCXUStems(on: root)
        addCXULeaves(on: root)
        addCXUBees(on: root)
        addCXUDew(on: root)
        addCXUGrass(on: root)
        addCXUButterfly(on: root)
        addCXUStone(on: root)
        addCXUSoil(on: root)
        addCXUCloth(on: root)
        addCXUBase(on: root)
        addCXUShadow(on: root)
        polishSoftRubberGlovesMossCrestMaterials(on: root)
    }

    private static func addCXUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRubberGlovesMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXUStems(on root: SCNNode) {
        if root.childNode(withName: "htCXUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRubberGlovesMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRubberGlovesMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXUBees(on root: SCNNode) {
        if root.childNode(withName: "htCXUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRubberGlovesMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXUDew(on root: SCNNode) {
        if root.childNode(withName: "htCXUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRubberGlovesMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRubberGlovesMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRubberGlovesMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXUStone(on root: SCNNode) {
        if root.childNode(withName: "htCXUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRubberGlovesMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRubberGlovesMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRubberGlovesMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXUBase(on root: SCNNode) {
        if root.childNode(withName: "htCXUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRubberGlovesMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRubberGlovesMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRubberGlovesMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
