import SceneKit
import UIKit

/// Soft HT SoftPodiumRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYUBlooms(on: root)
        addIYUStems(on: root)
        addIYULeaves(on: root)
        addIYUBees(on: root)
        addIYUDew(on: root)
        addIYUGrass(on: root)
        addIYUButterfly(on: root)
        addIYUStone(on: root)
        addIYUSoil(on: root)
        addIYUCloth(on: root)
        addIYUBase(on: root)
        addIYUShadow(on: root)
        polishSoftPodiumRedBarnMossCrestMaterials(on: root)
    }

    private static func addIYUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYUStems(on root: SCNNode) {
        if root.childNode(withName: "htIYUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYUBees(on root: SCNNode) {
        if root.childNode(withName: "htIYUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYUDew(on root: SCNNode) {
        if root.childNode(withName: "htIYUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYUStone(on root: SCNNode) {
        if root.childNode(withName: "htIYUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPodiumRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPodiumRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYUBase(on root: SCNNode) {
        if root.childNode(withName: "htIYUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPodiumRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPodiumRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
