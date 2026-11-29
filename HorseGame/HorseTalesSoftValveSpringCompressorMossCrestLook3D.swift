import SceneKit
import UIKit

/// Soft HT SoftValveSpringCompressorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftValveSpringCompressorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECYBlooms(on: root)
        addECYStems(on: root)
        addECYLeaves(on: root)
        addECYBees(on: root)
        addECYDew(on: root)
        addECYGrass(on: root)
        addECYButterfly(on: root)
        addECYStone(on: root)
        addECYSoil(on: root)
        addECYCloth(on: root)
        addECYBase(on: root)
        addECYShadow(on: root)
        polishSoftValveSpringCompressorMossCrestMaterials(on: root)
    }

    private static func addECYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softValveSpringCompressorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECYStems(on root: SCNNode) {
        if root.childNode(withName: "htECYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softValveSpringCompressorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softValveSpringCompressorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECYBees(on root: SCNNode) {
        if root.childNode(withName: "htECYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softValveSpringCompressorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECYDew(on root: SCNNode) {
        if root.childNode(withName: "htECYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softValveSpringCompressorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECYGrass(on root: SCNNode) {
        if root.childNode(withName: "htECYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softValveSpringCompressorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softValveSpringCompressorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECYStone(on root: SCNNode) {
        if root.childNode(withName: "htECYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softValveSpringCompressorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECYSoil(on root: SCNNode) {
        if root.childNode(withName: "htECYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softValveSpringCompressorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECYCloth(on root: SCNNode) {
        if root.childNode(withName: "htECYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softValveSpringCompressorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECYBase(on root: SCNNode) {
        if root.childNode(withName: "htECYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softValveSpringCompressorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECYShadow(on root: SCNNode) {
        if root.childNode(withName: "htECYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softValveSpringCompressorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftValveSpringCompressorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
