import SceneKit
import UIKit

/// Soft HT SoftStallKitShovelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitShovelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIVBlooms(on: root)
        addHIVStems(on: root)
        addHIVLeaves(on: root)
        addHIVBees(on: root)
        addHIVDew(on: root)
        addHIVGrass(on: root)
        addHIVButterfly(on: root)
        addHIVStone(on: root)
        addHIVSoil(on: root)
        addHIVCloth(on: root)
        addHIVBase(on: root)
        addHIVShadow(on: root)
        polishSoftStallKitShovelMossCrestMaterials(on: root)
    }

    private static func addHIVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitShovelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIVStems(on root: SCNNode) {
        if root.childNode(withName: "htHIVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitShovelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitShovelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIVBees(on root: SCNNode) {
        if root.childNode(withName: "htHIVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitShovelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIVDew(on root: SCNNode) {
        if root.childNode(withName: "htHIVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitShovelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitShovelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitShovelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIVStone(on root: SCNNode) {
        if root.childNode(withName: "htHIVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitShovelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHIVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallKitShovelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHIVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallKitShovelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIVBase(on root: SCNNode) {
        if root.childNode(withName: "htHIVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallKitShovelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallKitShovelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitShovelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
