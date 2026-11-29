import SceneKit
import UIKit

/// Soft HT SoftStallKitCameraMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitCameraMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJYBlooms(on: root)
        addHJYStems(on: root)
        addHJYLeaves(on: root)
        addHJYBees(on: root)
        addHJYDew(on: root)
        addHJYGrass(on: root)
        addHJYButterfly(on: root)
        addHJYStone(on: root)
        addHJYSoil(on: root)
        addHJYCloth(on: root)
        addHJYBase(on: root)
        addHJYShadow(on: root)
        polishSoftStallKitCameraMossCrestMaterials(on: root)
    }

    private static func addHJYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitCameraMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJYStems(on root: SCNNode) {
        if root.childNode(withName: "htHJYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitCameraMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitCameraMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJYBees(on root: SCNNode) {
        if root.childNode(withName: "htHJYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitCameraMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJYDew(on root: SCNNode) {
        if root.childNode(withName: "htHJYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitCameraMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitCameraMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitCameraMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJYStone(on root: SCNNode) {
        if root.childNode(withName: "htHJYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitCameraMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallKitCameraMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallKitCameraMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJYBase(on root: SCNNode) {
        if root.childNode(withName: "htHJYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallKitCameraMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallKitCameraMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitCameraMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
