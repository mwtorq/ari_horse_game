import SceneKit
import UIKit

/// Soft HT SoftStallKitWheelbarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitWheelbarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIYBlooms(on: root)
        addHIYStems(on: root)
        addHIYLeaves(on: root)
        addHIYBees(on: root)
        addHIYDew(on: root)
        addHIYGrass(on: root)
        addHIYButterfly(on: root)
        addHIYStone(on: root)
        addHIYSoil(on: root)
        addHIYCloth(on: root)
        addHIYBase(on: root)
        addHIYShadow(on: root)
        polishSoftStallKitWheelbarMossCrestMaterials(on: root)
    }

    private static func addHIYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitWheelbarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIYStems(on root: SCNNode) {
        if root.childNode(withName: "htHIYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitWheelbarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitWheelbarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIYBees(on root: SCNNode) {
        if root.childNode(withName: "htHIYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitWheelbarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIYDew(on root: SCNNode) {
        if root.childNode(withName: "htHIYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitWheelbarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitWheelbarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitWheelbarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIYStone(on root: SCNNode) {
        if root.childNode(withName: "htHIYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitWheelbarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHIYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStallKitWheelbarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHIYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStallKitWheelbarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIYBase(on root: SCNNode) {
        if root.childNode(withName: "htHIYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStallKitWheelbarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStallKitWheelbarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitWheelbarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
