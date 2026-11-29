import SceneKit
import UIKit

/// Soft HT IrisFan accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesIrisFanLook3D {

    static func applyAll(on root: SCNNode) {
        addIrisBlooms(on: root)
        addIrisStems(on: root)
        addIrisLeaves(on: root)
        addIrisBees(on: root)
        addIrisDew(on: root)
        addIrisGrass(on: root)
        addIrisButterfly(on: root)
        addIrisStone(on: root)
        addIrisSoil(on: root)
        addIrisCloth(on: root)
        addIrisBase(on: root)
        addIrisShadow(on: root)
        polishIrisFanMaterials(on: root)
    }

    private static func addIrisBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIrisBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrisBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.irisFanBloom(index: i)
            b.position = SCNVector3(p.x + -0.8 + Float(i % 4) * 0.12, 0.2, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIrisStems(on root: SCNNode) {
        if root.childNode(withName: "htIrisStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrisStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let s = GeometryKit3D.irisFanStem(index: i)
            s.position = SCNVector3(p.x + -0.8 + Float(i % 4) * 0.12, 0.1, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addIrisLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIrisLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrisLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.irisFanLeaf(index: i)
            l.position = SCNVector3(p.x + -0.8500000000000001 + Float(i) * 0.12, 0.08, p.z + -0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIrisBees(on root: SCNNode) {
        if root.childNode(withName: "htIrisBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrisBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.irisFanBee(index: i)
            b.position = SCNVector3(p.x + -0.7000000000000001 + Float(i) * 0.12, 0.35, p.z + -0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIrisDew(on root: SCNNode) {
        if root.childNode(withName: "htIrisDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrisDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.irisFanDew(index: i)
            d.position = SCNVector3(p.x + -0.75 + Float(i) * 0.08, 0.18, p.z + -0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIrisGrass(on root: SCNNode) {
        if root.childNode(withName: "htIrisGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrisGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.irisFanGrass(index: i)
            g.position = SCNVector3(p.x + -0.9 + Float(i) * 0.1, 0.1, p.z + -0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIrisButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIrisButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrisButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.irisFanButterfly(index: i)
            b.position = SCNVector3(p.x + -0.65 + Float(i) * 0.2, 0.4, p.z + -0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIrisStone(on root: SCNNode) {
        if root.childNode(withName: "htIrisStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrisStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.irisFanStone(index: i)
            s.position = SCNVector3(p.x + -0.9500000000000001 + Float(i) * 0.18, 0.05, p.z + -0.35)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addIrisSoil(on root: SCNNode) {
        if root.childNode(withName: "htIrisSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrisSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.irisFanSoil()
        s.position = SCNVector3(p.x + -0.65, 0.03, p.z + -0.45)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addIrisCloth(on root: SCNNode) {
        if root.childNode(withName: "htIrisCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrisCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.irisFanCloth()
        c.position = SCNVector3(p.x + -0.65, 0.04, p.z + -0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addIrisBase(on root: SCNNode) {
        if root.childNode(withName: "htIrisBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrisBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.irisFanBase()
        b.position = SCNVector3(p.x + -0.65, 0.01, p.z + -0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addIrisShadow(on root: SCNNode) {
        if root.childNode(withName: "htIrisShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIrisShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.irisFanShadow()
        sh.position = SCNVector3(p.x + -0.65, 0.005, p.z + -0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishIrisFanMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
