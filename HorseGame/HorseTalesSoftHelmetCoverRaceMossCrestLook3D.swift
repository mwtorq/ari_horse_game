import SceneKit
import UIKit

/// Soft HT SoftHelmetCoverRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetCoverRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKYBlooms(on: root)
        addGKYStems(on: root)
        addGKYLeaves(on: root)
        addGKYBees(on: root)
        addGKYDew(on: root)
        addGKYGrass(on: root)
        addGKYButterfly(on: root)
        addGKYStone(on: root)
        addGKYSoil(on: root)
        addGKYCloth(on: root)
        addGKYBase(on: root)
        addGKYShadow(on: root)
        polishSoftHelmetCoverRaceMossCrestMaterials(on: root)
    }

    private static func addGKYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetCoverRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKYStems(on root: SCNNode) {
        if root.childNode(withName: "htGKYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetCoverRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetCoverRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKYBees(on root: SCNNode) {
        if root.childNode(withName: "htGKYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetCoverRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKYDew(on root: SCNNode) {
        if root.childNode(withName: "htGKYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetCoverRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetCoverRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetCoverRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKYStone(on root: SCNNode) {
        if root.childNode(withName: "htGKYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetCoverRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetCoverRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetCoverRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKYBase(on root: SCNNode) {
        if root.childNode(withName: "htGKYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetCoverRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHelmetCoverRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetCoverRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
