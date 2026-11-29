import SceneKit
import UIKit

/// Soft HT SoftTelfaPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTelfaPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCINBlooms(on: root)
        addCINStems(on: root)
        addCINLeaves(on: root)
        addCINBees(on: root)
        addCINDew(on: root)
        addCINGrass(on: root)
        addCINButterfly(on: root)
        addCINStone(on: root)
        addCINSoil(on: root)
        addCINCloth(on: root)
        addCINBase(on: root)
        addCINShadow(on: root)
        polishSoftTelfaPadMossCrestMaterials(on: root)
    }

    private static func addCINBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCINBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCINBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTelfaPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCINStems(on root: SCNNode) {
        if root.childNode(withName: "htCINStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCINStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTelfaPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCINLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCINLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCINLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTelfaPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCINBees(on root: SCNNode) {
        if root.childNode(withName: "htCINBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCINBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTelfaPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCINDew(on root: SCNNode) {
        if root.childNode(withName: "htCINDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCINDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTelfaPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCINGrass(on root: SCNNode) {
        if root.childNode(withName: "htCINGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCINGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTelfaPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCINButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCINButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCINButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTelfaPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCINStone(on root: SCNNode) {
        if root.childNode(withName: "htCINStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCINStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTelfaPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCINSoil(on root: SCNNode) {
        if root.childNode(withName: "htCINSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCINSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTelfaPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCINCloth(on root: SCNNode) {
        if root.childNode(withName: "htCINCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCINCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTelfaPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCINBase(on root: SCNNode) {
        if root.childNode(withName: "htCINBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCINBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTelfaPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCINShadow(on root: SCNNode) {
        if root.childNode(withName: "htCINShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCINShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTelfaPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTelfaPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
