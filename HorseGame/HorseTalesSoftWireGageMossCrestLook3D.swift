import SceneKit
import UIKit

/// Soft HT SoftWireGageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWireGageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGIBlooms(on: root)
        addEGIStems(on: root)
        addEGILeaves(on: root)
        addEGIBees(on: root)
        addEGIDew(on: root)
        addEGIGrass(on: root)
        addEGIButterfly(on: root)
        addEGIStone(on: root)
        addEGISoil(on: root)
        addEGICloth(on: root)
        addEGIBase(on: root)
        addEGIShadow(on: root)
        polishSoftWireGageMossCrestMaterials(on: root)
    }

    private static func addEGIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWireGageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGIStems(on root: SCNNode) {
        if root.childNode(withName: "htEGIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWireGageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWireGageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGIBees(on root: SCNNode) {
        if root.childNode(withName: "htEGIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWireGageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGIDew(on root: SCNNode) {
        if root.childNode(withName: "htEGIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWireGageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWireGageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWireGageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGIStone(on root: SCNNode) {
        if root.childNode(withName: "htEGIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWireGageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGISoil(on root: SCNNode) {
        if root.childNode(withName: "htEGISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWireGageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGICloth(on root: SCNNode) {
        if root.childNode(withName: "htEGICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWireGageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGIBase(on root: SCNNode) {
        if root.childNode(withName: "htEGIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWireGageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWireGageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWireGageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
