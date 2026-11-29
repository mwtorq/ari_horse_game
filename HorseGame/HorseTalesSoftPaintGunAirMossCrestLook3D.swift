import SceneKit
import UIKit

/// Soft HT SoftPaintGunAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaintGunAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOEBlooms(on: root)
        addEOEStems(on: root)
        addEOELeaves(on: root)
        addEOEBees(on: root)
        addEOEDew(on: root)
        addEOEGrass(on: root)
        addEOEButterfly(on: root)
        addEOEStone(on: root)
        addEOESoil(on: root)
        addEOECloth(on: root)
        addEOEBase(on: root)
        addEOEShadow(on: root)
        polishSoftPaintGunAirMossCrestMaterials(on: root)
    }

    private static func addEOEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaintGunAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOEStems(on root: SCNNode) {
        if root.childNode(withName: "htEOEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaintGunAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaintGunAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOEBees(on root: SCNNode) {
        if root.childNode(withName: "htEOEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaintGunAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOEDew(on root: SCNNode) {
        if root.childNode(withName: "htEOEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaintGunAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaintGunAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaintGunAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOEStone(on root: SCNNode) {
        if root.childNode(withName: "htEOEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaintGunAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOESoil(on root: SCNNode) {
        if root.childNode(withName: "htEOESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaintGunAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOECloth(on root: SCNNode) {
        if root.childNode(withName: "htEOECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaintGunAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOEBase(on root: SCNNode) {
        if root.childNode(withName: "htEOEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaintGunAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPaintGunAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaintGunAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
