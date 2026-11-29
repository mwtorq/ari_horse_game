import SceneKit
import UIKit

/// Soft HT SoftWickLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWickLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWicBlooms(on: root)
        addWicStems(on: root)
        addWicLeaves(on: root)
        addWicBees(on: root)
        addWicDew(on: root)
        addWicGrass(on: root)
        addWicButterfly(on: root)
        addWicStone(on: root)
        addWicSoil(on: root)
        addWicCloth(on: root)
        addWicBase(on: root)
        addWicShadow(on: root)
        polishSoftWickLichenCrestMaterials(on: root)
    }

    private static func addWicBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWicBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWicBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWickLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWicStems(on root: SCNNode) {
        if root.childNode(withName: "htWicStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWicStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWickLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWicLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWicLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWicLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWickLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWicBees(on root: SCNNode) {
        if root.childNode(withName: "htWicBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWicBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWickLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWicDew(on root: SCNNode) {
        if root.childNode(withName: "htWicDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWicDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWickLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWicGrass(on root: SCNNode) {
        if root.childNode(withName: "htWicGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWicGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWickLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWicButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWicButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWicButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWickLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWicStone(on root: SCNNode) {
        if root.childNode(withName: "htWicStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWicStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWickLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWicSoil(on root: SCNNode) {
        if root.childNode(withName: "htWicSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWicSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWickLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWicCloth(on root: SCNNode) {
        if root.childNode(withName: "htWicCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWicCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWickLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWicBase(on root: SCNNode) {
        if root.childNode(withName: "htWicBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWicBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWickLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWicShadow(on root: SCNNode) {
        if root.childNode(withName: "htWicShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWicShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWickLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWickLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
