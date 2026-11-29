import SceneKit
import UIKit

/// Soft HT SoftStirrupWideMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupWideMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXMBlooms(on: root)
        addHXMStems(on: root)
        addHXMLeaves(on: root)
        addHXMBees(on: root)
        addHXMDew(on: root)
        addHXMGrass(on: root)
        addHXMButterfly(on: root)
        addHXMStone(on: root)
        addHXMSoil(on: root)
        addHXMCloth(on: root)
        addHXMBase(on: root)
        addHXMShadow(on: root)
        polishSoftStirrupWideMossCrestMaterials(on: root)
    }

    private static func addHXMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupWideMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXMStems(on root: SCNNode) {
        if root.childNode(withName: "htHXMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupWideMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupWideMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXMBees(on root: SCNNode) {
        if root.childNode(withName: "htHXMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupWideMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXMDew(on root: SCNNode) {
        if root.childNode(withName: "htHXMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupWideMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupWideMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupWideMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXMStone(on root: SCNNode) {
        if root.childNode(withName: "htHXMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupWideMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupWideMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupWideMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXMBase(on root: SCNNode) {
        if root.childNode(withName: "htHXMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupWideMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupWideMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupWideMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
