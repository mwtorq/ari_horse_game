import SceneKit
import UIKit

/// Soft HT SoftTackTrunkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackTrunkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addImkBlooms(on: root)
        addImkStems(on: root)
        addImkLeaves(on: root)
        addImkBees(on: root)
        addImkDew(on: root)
        addImkGrass(on: root)
        addImkButterfly(on: root)
        addImkStone(on: root)
        addImkSoil(on: root)
        addImkCloth(on: root)
        addImkBase(on: root)
        addImkShadow(on: root)
        polishSoftTackTrunkMossCrestMaterials(on: root)
    }

    private static func addImkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htImkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImkBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackTrunkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addImkStems(on root: SCNNode) {
        if root.childNode(withName: "htImkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImkStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackTrunkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addImkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htImkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImkLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackTrunkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addImkBees(on root: SCNNode) {
        if root.childNode(withName: "htImkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImkBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackTrunkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addImkDew(on root: SCNNode) {
        if root.childNode(withName: "htImkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImkDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackTrunkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addImkGrass(on root: SCNNode) {
        if root.childNode(withName: "htImkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImkGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackTrunkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addImkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htImkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImkButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackTrunkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addImkStone(on root: SCNNode) {
        if root.childNode(withName: "htImkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImkStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackTrunkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addImkSoil(on root: SCNNode) {
        if root.childNode(withName: "htImkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImkSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackTrunkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addImkCloth(on root: SCNNode) {
        if root.childNode(withName: "htImkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImkCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackTrunkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addImkBase(on root: SCNNode) {
        if root.childNode(withName: "htImkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImkBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackTrunkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addImkShadow(on root: SCNNode) {
        if root.childNode(withName: "htImkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImkShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTackTrunkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackTrunkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
