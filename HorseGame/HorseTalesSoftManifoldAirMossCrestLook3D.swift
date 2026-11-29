import SceneKit
import UIKit

/// Soft HT SoftManifoldAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManifoldAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELUBlooms(on: root)
        addELUStems(on: root)
        addELULeaves(on: root)
        addELUBees(on: root)
        addELUDew(on: root)
        addELUGrass(on: root)
        addELUButterfly(on: root)
        addELUStone(on: root)
        addELUSoil(on: root)
        addELUCloth(on: root)
        addELUBase(on: root)
        addELUShadow(on: root)
        polishSoftManifoldAirMossCrestMaterials(on: root)
    }

    private static func addELUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softManifoldAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELUStems(on root: SCNNode) {
        if root.childNode(withName: "htELUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softManifoldAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELULeaves(on root: SCNNode) {
        if root.childNode(withName: "htELULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softManifoldAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELUBees(on root: SCNNode) {
        if root.childNode(withName: "htELUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softManifoldAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELUDew(on root: SCNNode) {
        if root.childNode(withName: "htELUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softManifoldAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELUGrass(on root: SCNNode) {
        if root.childNode(withName: "htELUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softManifoldAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softManifoldAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELUStone(on root: SCNNode) {
        if root.childNode(withName: "htELUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softManifoldAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELUSoil(on root: SCNNode) {
        if root.childNode(withName: "htELUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManifoldAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELUCloth(on root: SCNNode) {
        if root.childNode(withName: "htELUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManifoldAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELUBase(on root: SCNNode) {
        if root.childNode(withName: "htELUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManifoldAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELUShadow(on root: SCNNode) {
        if root.childNode(withName: "htELUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softManifoldAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManifoldAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
