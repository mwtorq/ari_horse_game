import SceneKit
import UIKit

/// Soft HT SoftStagBeetleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStagBeetleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXbpBlooms(on: root)
        addXbpStems(on: root)
        addXbpLeaves(on: root)
        addXbpBees(on: root)
        addXbpDew(on: root)
        addXbpGrass(on: root)
        addXbpButterfly(on: root)
        addXbpStone(on: root)
        addXbpSoil(on: root)
        addXbpCloth(on: root)
        addXbpBase(on: root)
        addXbpShadow(on: root)
        polishSoftStagBeetleMossCrestMaterials(on: root)
    }

    private static func addXbpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXbpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStagBeetleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXbpStems(on root: SCNNode) {
        if root.childNode(withName: "htXbpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStagBeetleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXbpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXbpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStagBeetleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXbpBees(on root: SCNNode) {
        if root.childNode(withName: "htXbpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStagBeetleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXbpDew(on root: SCNNode) {
        if root.childNode(withName: "htXbpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStagBeetleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXbpGrass(on root: SCNNode) {
        if root.childNode(withName: "htXbpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStagBeetleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXbpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXbpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStagBeetleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXbpStone(on root: SCNNode) {
        if root.childNode(withName: "htXbpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStagBeetleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXbpSoil(on root: SCNNode) {
        if root.childNode(withName: "htXbpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStagBeetleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXbpCloth(on root: SCNNode) {
        if root.childNode(withName: "htXbpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStagBeetleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXbpBase(on root: SCNNode) {
        if root.childNode(withName: "htXbpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStagBeetleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXbpShadow(on root: SCNNode) {
        if root.childNode(withName: "htXbpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXbpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStagBeetleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStagBeetleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
