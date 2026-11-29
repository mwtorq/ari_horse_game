import SceneKit
import UIKit

/// Soft HT SoftCoasterStackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoasterStackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWNBlooms(on: root)
        addDWNStems(on: root)
        addDWNLeaves(on: root)
        addDWNBees(on: root)
        addDWNDew(on: root)
        addDWNGrass(on: root)
        addDWNButterfly(on: root)
        addDWNStone(on: root)
        addDWNSoil(on: root)
        addDWNCloth(on: root)
        addDWNBase(on: root)
        addDWNShadow(on: root)
        polishSoftCoasterStackMossCrestMaterials(on: root)
    }

    private static func addDWNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoasterStackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWNStems(on root: SCNNode) {
        if root.childNode(withName: "htDWNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoasterStackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoasterStackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWNBees(on root: SCNNode) {
        if root.childNode(withName: "htDWNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoasterStackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWNDew(on root: SCNNode) {
        if root.childNode(withName: "htDWNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoasterStackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoasterStackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoasterStackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWNStone(on root: SCNNode) {
        if root.childNode(withName: "htDWNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoasterStackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoasterStackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoasterStackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWNBase(on root: SCNNode) {
        if root.childNode(withName: "htDWNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoasterStackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCoasterStackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoasterStackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
