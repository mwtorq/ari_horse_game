import SceneKit
import UIKit

/// Soft HT SoftPrairieSmoke accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieSmokeLook3D {

    static func applyAll(on root: SCNNode) {
        addPsuBlooms(on: root)
        addPsuStems(on: root)
        addPsuLeaves(on: root)
        addPsuBees(on: root)
        addPsuDew(on: root)
        addPsuGrass(on: root)
        addPsuButterfly(on: root)
        addPsuStone(on: root)
        addPsuSoil(on: root)
        addPsuCloth(on: root)
        addPsuBase(on: root)
        addPsuShadow(on: root)
        polishSoftPrairieSmokeMaterials(on: root)
    }

    private static func addPsuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPsuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsuBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieSmokeBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsuStems(on root: SCNNode) {
        if root.childNode(withName: "htPsuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsuStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieSmokeStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPsuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPsuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsuLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieSmokeLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPsuBees(on root: SCNNode) {
        if root.childNode(withName: "htPsuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsuBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieSmokeBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsuDew(on root: SCNNode) {
        if root.childNode(withName: "htPsuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsuDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieSmokeDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPsuGrass(on root: SCNNode) {
        if root.childNode(withName: "htPsuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsuGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieSmokeGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPsuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPsuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsuButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieSmokeButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsuStone(on root: SCNNode) {
        if root.childNode(withName: "htPsuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsuStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieSmokeStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPsuSoil(on root: SCNNode) {
        if root.childNode(withName: "htPsuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsuSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieSmokeSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsuCloth(on root: SCNNode) {
        if root.childNode(withName: "htPsuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsuCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieSmokeCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsuBase(on root: SCNNode) {
        if root.childNode(withName: "htPsuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsuBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieSmokeBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsuShadow(on root: SCNNode) {
        if root.childNode(withName: "htPsuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsuShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieSmokeShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieSmokeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
