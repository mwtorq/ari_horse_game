import SceneKit
import UIKit

/// Soft HT SoftParsleyRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftParsleyRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHMBlooms(on: root)
        addAHMStems(on: root)
        addAHMLeaves(on: root)
        addAHMBees(on: root)
        addAHMDew(on: root)
        addAHMGrass(on: root)
        addAHMButterfly(on: root)
        addAHMStone(on: root)
        addAHMSoil(on: root)
        addAHMCloth(on: root)
        addAHMBase(on: root)
        addAHMShadow(on: root)
        polishSoftParsleyRowMossCrestMaterials(on: root)
    }

    private static func addAHMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softParsleyRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHMStems(on root: SCNNode) {
        if root.childNode(withName: "htAHMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softParsleyRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softParsleyRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHMBees(on root: SCNNode) {
        if root.childNode(withName: "htAHMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softParsleyRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHMDew(on root: SCNNode) {
        if root.childNode(withName: "htAHMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softParsleyRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHMGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softParsleyRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softParsleyRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHMStone(on root: SCNNode) {
        if root.childNode(withName: "htAHMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softParsleyRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHMSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParsleyRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHMCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParsleyRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHMBase(on root: SCNNode) {
        if root.childNode(withName: "htAHMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParsleyRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHMShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softParsleyRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftParsleyRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
