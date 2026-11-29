import SceneKit
import UIKit

/// Soft HT SoftAnemometerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnemometerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBUBlooms(on: root)
        addEBUStems(on: root)
        addEBULeaves(on: root)
        addEBUBees(on: root)
        addEBUDew(on: root)
        addEBUGrass(on: root)
        addEBUButterfly(on: root)
        addEBUStone(on: root)
        addEBUSoil(on: root)
        addEBUCloth(on: root)
        addEBUBase(on: root)
        addEBUShadow(on: root)
        polishSoftAnemometerMossCrestMaterials(on: root)
    }

    private static func addEBUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnemometerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBUStems(on root: SCNNode) {
        if root.childNode(withName: "htEBUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnemometerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnemometerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBUBees(on root: SCNNode) {
        if root.childNode(withName: "htEBUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnemometerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBUDew(on root: SCNNode) {
        if root.childNode(withName: "htEBUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnemometerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnemometerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnemometerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBUStone(on root: SCNNode) {
        if root.childNode(withName: "htEBUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnemometerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnemometerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnemometerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBUBase(on root: SCNNode) {
        if root.childNode(withName: "htEBUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnemometerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnemometerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnemometerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
