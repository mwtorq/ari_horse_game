import SceneKit
import UIKit

/// Soft HT SoftManureCartBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureCartBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXUBlooms(on: root)
        addGXUStems(on: root)
        addGXULeaves(on: root)
        addGXUBees(on: root)
        addGXUDew(on: root)
        addGXUGrass(on: root)
        addGXUButterfly(on: root)
        addGXUStone(on: root)
        addGXUSoil(on: root)
        addGXUCloth(on: root)
        addGXUBase(on: root)
        addGXUShadow(on: root)
        polishSoftManureCartBarnMossCrestMaterials(on: root)
    }

    private static func addGXUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureCartBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXUStems(on root: SCNNode) {
        if root.childNode(withName: "htGXUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureCartBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXULeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureCartBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXUBees(on root: SCNNode) {
        if root.childNode(withName: "htGXUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureCartBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXUDew(on root: SCNNode) {
        if root.childNode(withName: "htGXUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureCartBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXUGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureCartBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureCartBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXUStone(on root: SCNNode) {
        if root.childNode(withName: "htGXUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureCartBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXUSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManureCartBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXUCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManureCartBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXUBase(on root: SCNNode) {
        if root.childNode(withName: "htGXUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManureCartBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXUShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManureCartBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureCartBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
