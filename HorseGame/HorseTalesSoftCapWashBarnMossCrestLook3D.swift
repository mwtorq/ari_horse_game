import SceneKit
import UIKit

/// Soft HT SoftCapWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWUBlooms(on: root)
        addJWUStems(on: root)
        addJWULeaves(on: root)
        addJWUBees(on: root)
        addJWUDew(on: root)
        addJWUGrass(on: root)
        addJWUButterfly(on: root)
        addJWUStone(on: root)
        addJWUSoil(on: root)
        addJWUCloth(on: root)
        addJWUBase(on: root)
        addJWUShadow(on: root)
        polishSoftCapWashBarnMossCrestMaterials(on: root)
    }

    private static func addJWUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWUStems(on root: SCNNode) {
        if root.childNode(withName: "htJWUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWULeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWUBees(on root: SCNNode) {
        if root.childNode(withName: "htJWUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWUDew(on root: SCNNode) {
        if root.childNode(withName: "htJWUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWUGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWUStone(on root: SCNNode) {
        if root.childNode(withName: "htJWUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWUSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCapWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWUCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCapWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWUBase(on root: SCNNode) {
        if root.childNode(withName: "htJWUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCapWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWUShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCapWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
