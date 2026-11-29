import SceneKit
import UIKit

/// Soft HT SoftGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAbwBlooms(on: root)
        addAbwStems(on: root)
        addAbwLeaves(on: root)
        addAbwBees(on: root)
        addAbwDew(on: root)
        addAbwGrass(on: root)
        addAbwButterfly(on: root)
        addAbwStone(on: root)
        addAbwSoil(on: root)
        addAbwCloth(on: root)
        addAbwBase(on: root)
        addAbwShadow(on: root)
        polishSoftGateMossCrestMaterials(on: root)
    }

    private static func addAbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbwStems(on root: SCNNode) {
        if root.childNode(withName: "htAbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAbwBees(on root: SCNNode) {
        if root.childNode(withName: "htAbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbwDew(on root: SCNNode) {
        if root.childNode(withName: "htAbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htAbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbwStone(on root: SCNNode) {
        if root.childNode(withName: "htAbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htAbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htAbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbwBase(on root: SCNNode) {
        if root.childNode(withName: "htAbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htAbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
