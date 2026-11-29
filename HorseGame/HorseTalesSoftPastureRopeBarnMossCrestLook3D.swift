import SceneKit
import UIKit

/// Soft HT SoftPastureRopeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureRopeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZIBlooms(on: root)
        addGZIStems(on: root)
        addGZILeaves(on: root)
        addGZIBees(on: root)
        addGZIDew(on: root)
        addGZIGrass(on: root)
        addGZIButterfly(on: root)
        addGZIStone(on: root)
        addGZISoil(on: root)
        addGZICloth(on: root)
        addGZIBase(on: root)
        addGZIShadow(on: root)
        polishSoftPastureRopeBarnMossCrestMaterials(on: root)
    }

    private static func addGZIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureRopeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZIStems(on root: SCNNode) {
        if root.childNode(withName: "htGZIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureRopeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureRopeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZIBees(on root: SCNNode) {
        if root.childNode(withName: "htGZIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureRopeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZIDew(on root: SCNNode) {
        if root.childNode(withName: "htGZIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureRopeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureRopeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureRopeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZIStone(on root: SCNNode) {
        if root.childNode(withName: "htGZIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureRopeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZISoil(on root: SCNNode) {
        if root.childNode(withName: "htGZISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureRopeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZICloth(on root: SCNNode) {
        if root.childNode(withName: "htGZICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureRopeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZIBase(on root: SCNNode) {
        if root.childNode(withName: "htGZIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureRopeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureRopeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureRopeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
