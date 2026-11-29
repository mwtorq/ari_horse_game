import SceneKit
import UIKit

/// Soft HT SoftBaptisiaStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBaptisiaStemLook3D {

    static func applyAll(on root: SCNNode) {
        addBpsBlooms(on: root)
        addBpsStems(on: root)
        addBpsLeaves(on: root)
        addBpsBees(on: root)
        addBpsDew(on: root)
        addBpsGrass(on: root)
        addBpsButterfly(on: root)
        addBpsStone(on: root)
        addBpsSoil(on: root)
        addBpsCloth(on: root)
        addBpsBase(on: root)
        addBpsShadow(on: root)
        polishSoftBaptisiaStemMaterials(on: root)
    }

    private static func addBpsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBpsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBaptisiaStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBpsStems(on root: SCNNode) {
        if root.childNode(withName: "htBpsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBaptisiaStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBpsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBpsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBaptisiaStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.47)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBpsBees(on root: SCNNode) {
        if root.childNode(withName: "htBpsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBaptisiaStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBpsDew(on root: SCNNode) {
        if root.childNode(withName: "htBpsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBaptisiaStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.57)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBpsGrass(on root: SCNNode) {
        if root.childNode(withName: "htBpsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBaptisiaStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.42)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBpsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBpsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBaptisiaStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBpsStone(on root: SCNNode) {
        if root.childNode(withName: "htBpsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBaptisiaStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.67)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBpsSoil(on root: SCNNode) {
        if root.childNode(withName: "htBpsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaptisiaStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBpsCloth(on root: SCNNode) {
        if root.childNode(withName: "htBpsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaptisiaStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBpsBase(on root: SCNNode) {
        if root.childNode(withName: "htBpsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaptisiaStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBpsShadow(on root: SCNNode) {
        if root.childNode(withName: "htBpsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBpsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBaptisiaStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBaptisiaStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
