import SceneKit
import UIKit

/// Soft HT SoftJiggerCupMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJiggerCupMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXUBlooms(on: root)
        addDXUStems(on: root)
        addDXULeaves(on: root)
        addDXUBees(on: root)
        addDXUDew(on: root)
        addDXUGrass(on: root)
        addDXUButterfly(on: root)
        addDXUStone(on: root)
        addDXUSoil(on: root)
        addDXUCloth(on: root)
        addDXUBase(on: root)
        addDXUShadow(on: root)
        polishSoftJiggerCupMossCrestMaterials(on: root)
    }

    private static func addDXUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softJiggerCupMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXUStems(on root: SCNNode) {
        if root.childNode(withName: "htDXUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softJiggerCupMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softJiggerCupMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXUBees(on root: SCNNode) {
        if root.childNode(withName: "htDXUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softJiggerCupMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXUDew(on root: SCNNode) {
        if root.childNode(withName: "htDXUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softJiggerCupMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softJiggerCupMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softJiggerCupMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXUStone(on root: SCNNode) {
        if root.childNode(withName: "htDXUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softJiggerCupMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJiggerCupMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJiggerCupMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXUBase(on root: SCNNode) {
        if root.childNode(withName: "htDXUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJiggerCupMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJiggerCupMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJiggerCupMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
