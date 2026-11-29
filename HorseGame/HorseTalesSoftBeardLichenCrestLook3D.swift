import SceneKit
import UIKit

/// Soft HT SoftBeardLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeardLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBezBlooms(on: root)
        addBezStems(on: root)
        addBezLeaves(on: root)
        addBezBees(on: root)
        addBezDew(on: root)
        addBezGrass(on: root)
        addBezButterfly(on: root)
        addBezStone(on: root)
        addBezSoil(on: root)
        addBezCloth(on: root)
        addBezBase(on: root)
        addBezShadow(on: root)
        polishSoftBeardLichenCrestMaterials(on: root)
    }

    private static func addBezBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBezBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBezBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeardLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBezStems(on root: SCNNode) {
        if root.childNode(withName: "htBezStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBezStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeardLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBezLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBezLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBezLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeardLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBezBees(on root: SCNNode) {
        if root.childNode(withName: "htBezBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBezBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeardLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBezDew(on root: SCNNode) {
        if root.childNode(withName: "htBezDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBezDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeardLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBezGrass(on root: SCNNode) {
        if root.childNode(withName: "htBezGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBezGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeardLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBezButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBezButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBezButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeardLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBezStone(on root: SCNNode) {
        if root.childNode(withName: "htBezStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBezStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeardLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBezSoil(on root: SCNNode) {
        if root.childNode(withName: "htBezSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBezSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeardLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBezCloth(on root: SCNNode) {
        if root.childNode(withName: "htBezCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBezCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeardLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBezBase(on root: SCNNode) {
        if root.childNode(withName: "htBezBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBezBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeardLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBezShadow(on root: SCNNode) {
        if root.childNode(withName: "htBezShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBezShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeardLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeardLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
