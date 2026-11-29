import SceneKit
import UIKit

/// Soft HT SoftSalamanderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSalamanderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHfpBlooms(on: root)
        addHfpStems(on: root)
        addHfpLeaves(on: root)
        addHfpBees(on: root)
        addHfpDew(on: root)
        addHfpGrass(on: root)
        addHfpButterfly(on: root)
        addHfpStone(on: root)
        addHfpSoil(on: root)
        addHfpCloth(on: root)
        addHfpBase(on: root)
        addHfpShadow(on: root)
        polishSoftSalamanderMossCrestMaterials(on: root)
    }

    private static func addHfpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHfpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHfpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSalamanderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHfpStems(on root: SCNNode) {
        if root.childNode(withName: "htHfpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHfpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSalamanderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHfpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHfpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHfpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSalamanderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHfpBees(on root: SCNNode) {
        if root.childNode(withName: "htHfpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHfpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSalamanderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHfpDew(on root: SCNNode) {
        if root.childNode(withName: "htHfpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHfpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSalamanderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHfpGrass(on root: SCNNode) {
        if root.childNode(withName: "htHfpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHfpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSalamanderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHfpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHfpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHfpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSalamanderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHfpStone(on root: SCNNode) {
        if root.childNode(withName: "htHfpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHfpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSalamanderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHfpSoil(on root: SCNNode) {
        if root.childNode(withName: "htHfpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHfpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSalamanderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHfpCloth(on root: SCNNode) {
        if root.childNode(withName: "htHfpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHfpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSalamanderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHfpBase(on root: SCNNode) {
        if root.childNode(withName: "htHfpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHfpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSalamanderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHfpShadow(on root: SCNNode) {
        if root.childNode(withName: "htHfpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHfpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSalamanderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSalamanderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
