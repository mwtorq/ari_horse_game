import SceneKit
import UIKit

/// Soft HT SoftPodiumFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZEBlooms(on: root)
        addIZEStems(on: root)
        addIZELeaves(on: root)
        addIZEBees(on: root)
        addIZEDew(on: root)
        addIZEGrass(on: root)
        addIZEButterfly(on: root)
        addIZEStone(on: root)
        addIZESoil(on: root)
        addIZECloth(on: root)
        addIZEBase(on: root)
        addIZEShadow(on: root)
        polishSoftPodiumFitBarnMossCrestMaterials(on: root)
    }

    private static func addIZEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZEStems(on root: SCNNode) {
        if root.childNode(withName: "htIZEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZEBees(on root: SCNNode) {
        if root.childNode(withName: "htIZEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZEDew(on root: SCNNode) {
        if root.childNode(withName: "htIZEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZEStone(on root: SCNNode) {
        if root.childNode(withName: "htIZEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZESoil(on root: SCNNode) {
        if root.childNode(withName: "htIZESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPodiumFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZECloth(on root: SCNNode) {
        if root.childNode(withName: "htIZECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPodiumFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZEBase(on root: SCNNode) {
        if root.childNode(withName: "htIZEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPodiumFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPodiumFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
