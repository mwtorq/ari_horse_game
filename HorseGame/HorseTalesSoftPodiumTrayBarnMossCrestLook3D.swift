import SceneKit
import UIKit

/// Soft HT SoftPodiumTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZUBlooms(on: root)
        addIZUStems(on: root)
        addIZULeaves(on: root)
        addIZUBees(on: root)
        addIZUDew(on: root)
        addIZUGrass(on: root)
        addIZUButterfly(on: root)
        addIZUStone(on: root)
        addIZUSoil(on: root)
        addIZUCloth(on: root)
        addIZUBase(on: root)
        addIZUShadow(on: root)
        polishSoftPodiumTrayBarnMossCrestMaterials(on: root)
    }

    private static func addIZUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZUStems(on root: SCNNode) {
        if root.childNode(withName: "htIZUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZUBees(on root: SCNNode) {
        if root.childNode(withName: "htIZUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZUDew(on root: SCNNode) {
        if root.childNode(withName: "htIZUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZUStone(on root: SCNNode) {
        if root.childNode(withName: "htIZUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPodiumTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPodiumTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZUBase(on root: SCNNode) {
        if root.childNode(withName: "htIZUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPodiumTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPodiumTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
