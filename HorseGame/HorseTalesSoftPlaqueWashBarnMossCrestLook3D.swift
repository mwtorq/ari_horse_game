import SceneKit
import UIKit

/// Soft HT SoftPlaqueWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYEBlooms(on: root)
        addIYEStems(on: root)
        addIYELeaves(on: root)
        addIYEBees(on: root)
        addIYEDew(on: root)
        addIYEGrass(on: root)
        addIYEButterfly(on: root)
        addIYEStone(on: root)
        addIYESoil(on: root)
        addIYECloth(on: root)
        addIYEBase(on: root)
        addIYEShadow(on: root)
        polishSoftPlaqueWashBarnMossCrestMaterials(on: root)
    }

    private static func addIYEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYEStems(on root: SCNNode) {
        if root.childNode(withName: "htIYEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYEBees(on root: SCNNode) {
        if root.childNode(withName: "htIYEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYEDew(on root: SCNNode) {
        if root.childNode(withName: "htIYEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYEStone(on root: SCNNode) {
        if root.childNode(withName: "htIYEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYESoil(on root: SCNNode) {
        if root.childNode(withName: "htIYESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaqueWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYECloth(on root: SCNNode) {
        if root.childNode(withName: "htIYECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaqueWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYEBase(on root: SCNNode) {
        if root.childNode(withName: "htIYEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaqueWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPlaqueWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
