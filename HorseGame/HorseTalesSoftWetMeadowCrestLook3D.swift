import SceneKit
import UIKit

/// Soft HT SoftWetMeadowCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWetMeadowCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWmcBlooms(on: root)
        addWmcStems(on: root)
        addWmcLeaves(on: root)
        addWmcBees(on: root)
        addWmcDew(on: root)
        addWmcGrass(on: root)
        addWmcButterfly(on: root)
        addWmcStone(on: root)
        addWmcSoil(on: root)
        addWmcCloth(on: root)
        addWmcBase(on: root)
        addWmcShadow(on: root)
        polishSoftWetMeadowCrestMaterials(on: root)
    }

    private static func addWmcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWmcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWetMeadowCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmcStems(on root: SCNNode) {
        if root.childNode(withName: "htWmcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWetMeadowCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWmcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWmcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWetMeadowCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWmcBees(on root: SCNNode) {
        if root.childNode(withName: "htWmcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWetMeadowCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmcDew(on root: SCNNode) {
        if root.childNode(withName: "htWmcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWetMeadowCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWmcGrass(on root: SCNNode) {
        if root.childNode(withName: "htWmcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWetMeadowCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWmcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWmcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWetMeadowCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmcStone(on root: SCNNode) {
        if root.childNode(withName: "htWmcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWetMeadowCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWmcSoil(on root: SCNNode) {
        if root.childNode(withName: "htWmcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWetMeadowCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmcCloth(on root: SCNNode) {
        if root.childNode(withName: "htWmcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWetMeadowCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmcBase(on root: SCNNode) {
        if root.childNode(withName: "htWmcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWetMeadowCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmcShadow(on root: SCNNode) {
        if root.childNode(withName: "htWmcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWetMeadowCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWetMeadowCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
