import SceneKit
import UIKit

/// Soft HT SoftWehaniRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWehaniRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFIBlooms(on: root)
        addAFIStems(on: root)
        addAFILeaves(on: root)
        addAFIBees(on: root)
        addAFIDew(on: root)
        addAFIGrass(on: root)
        addAFIButterfly(on: root)
        addAFIStone(on: root)
        addAFISoil(on: root)
        addAFICloth(on: root)
        addAFIBase(on: root)
        addAFIShadow(on: root)
        polishSoftWehaniRowMossCrestMaterials(on: root)
    }

    private static func addAFIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWehaniRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFIStems(on root: SCNNode) {
        if root.childNode(withName: "htAFIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWehaniRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFILeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWehaniRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFIBees(on root: SCNNode) {
        if root.childNode(withName: "htAFIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWehaniRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFIDew(on root: SCNNode) {
        if root.childNode(withName: "htAFIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWehaniRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFIGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWehaniRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWehaniRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFIStone(on root: SCNNode) {
        if root.childNode(withName: "htAFIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWehaniRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFISoil(on root: SCNNode) {
        if root.childNode(withName: "htAFISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWehaniRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFICloth(on root: SCNNode) {
        if root.childNode(withName: "htAFICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWehaniRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFIBase(on root: SCNNode) {
        if root.childNode(withName: "htAFIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWehaniRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFIShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWehaniRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWehaniRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
