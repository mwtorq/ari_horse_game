import SceneKit
import UIKit

/// Soft HT SoftSaddlePadQuiltMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddlePadQuiltMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJXBlooms(on: root)
        addFJXStems(on: root)
        addFJXLeaves(on: root)
        addFJXBees(on: root)
        addFJXDew(on: root)
        addFJXGrass(on: root)
        addFJXButterfly(on: root)
        addFJXStone(on: root)
        addFJXSoil(on: root)
        addFJXCloth(on: root)
        addFJXBase(on: root)
        addFJXShadow(on: root)
        polishSoftSaddlePadQuiltMossCrestMaterials(on: root)
    }

    private static func addFJXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddlePadQuiltMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJXStems(on root: SCNNode) {
        if root.childNode(withName: "htFJXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddlePadQuiltMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddlePadQuiltMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJXBees(on root: SCNNode) {
        if root.childNode(withName: "htFJXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddlePadQuiltMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJXDew(on root: SCNNode) {
        if root.childNode(withName: "htFJXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddlePadQuiltMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddlePadQuiltMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddlePadQuiltMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJXStone(on root: SCNNode) {
        if root.childNode(withName: "htFJXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddlePadQuiltMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddlePadQuiltMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddlePadQuiltMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJXBase(on root: SCNNode) {
        if root.childNode(withName: "htFJXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddlePadQuiltMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSaddlePadQuiltMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddlePadQuiltMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
