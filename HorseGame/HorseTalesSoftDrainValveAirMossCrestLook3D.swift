import SceneKit
import UIKit

/// Soft HT SoftDrainValveAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrainValveAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELYBlooms(on: root)
        addELYStems(on: root)
        addELYLeaves(on: root)
        addELYBees(on: root)
        addELYDew(on: root)
        addELYGrass(on: root)
        addELYButterfly(on: root)
        addELYStone(on: root)
        addELYSoil(on: root)
        addELYCloth(on: root)
        addELYBase(on: root)
        addELYShadow(on: root)
        polishSoftDrainValveAirMossCrestMaterials(on: root)
    }

    private static func addELYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrainValveAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELYStems(on root: SCNNode) {
        if root.childNode(withName: "htELYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrainValveAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrainValveAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELYBees(on root: SCNNode) {
        if root.childNode(withName: "htELYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrainValveAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELYDew(on root: SCNNode) {
        if root.childNode(withName: "htELYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrainValveAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELYGrass(on root: SCNNode) {
        if root.childNode(withName: "htELYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrainValveAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrainValveAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELYStone(on root: SCNNode) {
        if root.childNode(withName: "htELYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrainValveAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELYSoil(on root: SCNNode) {
        if root.childNode(withName: "htELYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDrainValveAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELYCloth(on root: SCNNode) {
        if root.childNode(withName: "htELYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDrainValveAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELYBase(on root: SCNNode) {
        if root.childNode(withName: "htELYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDrainValveAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELYShadow(on root: SCNNode) {
        if root.childNode(withName: "htELYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDrainValveAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrainValveAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
