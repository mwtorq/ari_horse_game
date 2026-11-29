import SceneKit
import UIKit

/// Soft HT SoftStirrupCageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupCageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWIBlooms(on: root)
        addHWIStems(on: root)
        addHWILeaves(on: root)
        addHWIBees(on: root)
        addHWIDew(on: root)
        addHWIGrass(on: root)
        addHWIButterfly(on: root)
        addHWIStone(on: root)
        addHWISoil(on: root)
        addHWICloth(on: root)
        addHWIBase(on: root)
        addHWIShadow(on: root)
        polishSoftStirrupCageMossCrestMaterials(on: root)
    }

    private static func addHWIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupCageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWIStems(on root: SCNNode) {
        if root.childNode(withName: "htHWIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupCageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupCageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWIBees(on root: SCNNode) {
        if root.childNode(withName: "htHWIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupCageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWIDew(on root: SCNNode) {
        if root.childNode(withName: "htHWIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupCageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupCageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupCageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWIStone(on root: SCNNode) {
        if root.childNode(withName: "htHWIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupCageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWISoil(on root: SCNNode) {
        if root.childNode(withName: "htHWISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupCageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWICloth(on root: SCNNode) {
        if root.childNode(withName: "htHWICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupCageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWIBase(on root: SCNNode) {
        if root.childNode(withName: "htHWIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupCageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupCageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupCageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
