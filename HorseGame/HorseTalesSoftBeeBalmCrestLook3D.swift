import SceneKit
import UIKit

/// Soft HT SoftBeeBalmCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeeBalmCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBbcBlooms(on: root)
        addBbcStems(on: root)
        addBbcLeaves(on: root)
        addBbcBees(on: root)
        addBbcDew(on: root)
        addBbcGrass(on: root)
        addBbcButterfly(on: root)
        addBbcStone(on: root)
        addBbcSoil(on: root)
        addBbcCloth(on: root)
        addBbcBase(on: root)
        addBbcShadow(on: root)
        polishSoftBeeBalmCrestMaterials(on: root)
    }

    private static func addBbcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBbcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeeBalmCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbcStems(on root: SCNNode) {
        if root.childNode(withName: "htBbcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeeBalmCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBbcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeeBalmCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.41)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBbcBees(on root: SCNNode) {
        if root.childNode(withName: "htBbcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeeBalmCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.56)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbcDew(on root: SCNNode) {
        if root.childNode(withName: "htBbcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeeBalmCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.51)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBbcGrass(on root: SCNNode) {
        if root.childNode(withName: "htBbcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeeBalmCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.36)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBbcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBbcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeeBalmCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbcStone(on root: SCNNode) {
        if root.childNode(withName: "htBbcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeeBalmCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.61)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbcSoil(on root: SCNNode) {
        if root.childNode(withName: "htBbcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbcCloth(on root: SCNNode) {
        if root.childNode(withName: "htBbcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbcBase(on root: SCNNode) {
        if root.childNode(withName: "htBbcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbcShadow(on root: SCNNode) {
        if root.childNode(withName: "htBbcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeeBalmCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
