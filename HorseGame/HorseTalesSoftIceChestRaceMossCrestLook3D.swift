import SceneKit
import UIKit

/// Soft HT SoftIceChestRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIceChestRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJSBlooms(on: root)
        addGJSStems(on: root)
        addGJSLeaves(on: root)
        addGJSBees(on: root)
        addGJSDew(on: root)
        addGJSGrass(on: root)
        addGJSButterfly(on: root)
        addGJSStone(on: root)
        addGJSSoil(on: root)
        addGJSCloth(on: root)
        addGJSBase(on: root)
        addGJSShadow(on: root)
        polishSoftIceChestRaceMossCrestMaterials(on: root)
    }

    private static func addGJSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softIceChestRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJSStems(on root: SCNNode) {
        if root.childNode(withName: "htGJSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softIceChestRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softIceChestRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJSBees(on root: SCNNode) {
        if root.childNode(withName: "htGJSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softIceChestRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJSDew(on root: SCNNode) {
        if root.childNode(withName: "htGJSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softIceChestRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softIceChestRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softIceChestRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJSStone(on root: SCNNode) {
        if root.childNode(withName: "htGJSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softIceChestRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIceChestRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIceChestRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJSBase(on root: SCNNode) {
        if root.childNode(withName: "htGJSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIceChestRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIceChestRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIceChestRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
