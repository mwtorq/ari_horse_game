import SceneKit
import UIKit

/// Soft HT SoftOswegoBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOswegoBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addOsbBlooms(on: root)
        addOsbStems(on: root)
        addOsbLeaves(on: root)
        addOsbBees(on: root)
        addOsbDew(on: root)
        addOsbGrass(on: root)
        addOsbButterfly(on: root)
        addOsbStone(on: root)
        addOsbSoil(on: root)
        addOsbCloth(on: root)
        addOsbBase(on: root)
        addOsbShadow(on: root)
        polishSoftOswegoBloomMaterials(on: root)
    }

    private static func addOsbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOsbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOswegoBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOsbStems(on root: SCNNode) {
        if root.childNode(withName: "htOsbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOswegoBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOsbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOsbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOswegoBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.43)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOsbBees(on root: SCNNode) {
        if root.childNode(withName: "htOsbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOswegoBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.58)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOsbDew(on root: SCNNode) {
        if root.childNode(withName: "htOsbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOswegoBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.53)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOsbGrass(on root: SCNNode) {
        if root.childNode(withName: "htOsbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOswegoBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.38)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOsbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOsbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOswegoBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOsbStone(on root: SCNNode) {
        if root.childNode(withName: "htOsbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOswegoBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.63)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOsbSoil(on root: SCNNode) {
        if root.childNode(withName: "htOsbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOswegoBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOsbCloth(on root: SCNNode) {
        if root.childNode(withName: "htOsbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOswegoBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOsbBase(on root: SCNNode) {
        if root.childNode(withName: "htOsbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOswegoBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOsbShadow(on root: SCNNode) {
        if root.childNode(withName: "htOsbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOswegoBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOswegoBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
