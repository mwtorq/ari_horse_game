import SceneKit
import UIKit

/// Soft HT SoftStirrupBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYOBlooms(on: root)
        addAYOStems(on: root)
        addAYOLeaves(on: root)
        addAYOBees(on: root)
        addAYODew(on: root)
        addAYOGrass(on: root)
        addAYOButterfly(on: root)
        addAYOStone(on: root)
        addAYOSoil(on: root)
        addAYOCloth(on: root)
        addAYOBase(on: root)
        addAYOShadow(on: root)
        polishSoftStirrupBarMossCrestMaterials(on: root)
    }

    private static func addAYOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYOStems(on root: SCNNode) {
        if root.childNode(withName: "htAYOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYOBees(on root: SCNNode) {
        if root.childNode(withName: "htAYOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYODew(on root: SCNNode) {
        if root.childNode(withName: "htAYODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYOGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYOStone(on root: SCNNode) {
        if root.childNode(withName: "htAYOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYOSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYOCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYOBase(on root: SCNNode) {
        if root.childNode(withName: "htAYOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYOShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
