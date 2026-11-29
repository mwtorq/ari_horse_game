import SceneKit
import UIKit

/// Soft HT SoftHornLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHornLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHotBlooms(on: root)
        addHotStems(on: root)
        addHotLeaves(on: root)
        addHotBees(on: root)
        addHotDew(on: root)
        addHotGrass(on: root)
        addHotButterfly(on: root)
        addHotStone(on: root)
        addHotSoil(on: root)
        addHotCloth(on: root)
        addHotBase(on: root)
        addHotShadow(on: root)
        polishSoftHornLichenCrestMaterials(on: root)
    }

    private static func addHotBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHotBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHotBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHornLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHotStems(on root: SCNNode) {
        if root.childNode(withName: "htHotStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHotStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHornLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHotLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHotLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHotLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHornLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHotBees(on root: SCNNode) {
        if root.childNode(withName: "htHotBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHotBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHornLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHotDew(on root: SCNNode) {
        if root.childNode(withName: "htHotDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHotDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHornLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHotGrass(on root: SCNNode) {
        if root.childNode(withName: "htHotGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHotGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHornLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHotButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHotButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHotButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHornLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHotStone(on root: SCNNode) {
        if root.childNode(withName: "htHotStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHotStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHornLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHotSoil(on root: SCNNode) {
        if root.childNode(withName: "htHotSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHotSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHornLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHotCloth(on root: SCNNode) {
        if root.childNode(withName: "htHotCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHotCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHornLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHotBase(on root: SCNNode) {
        if root.childNode(withName: "htHotBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHotBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHornLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHotShadow(on root: SCNNode) {
        if root.childNode(withName: "htHotShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHotShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHornLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHornLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
