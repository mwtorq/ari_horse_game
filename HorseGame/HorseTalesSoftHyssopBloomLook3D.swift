import SceneKit
import UIKit

/// Soft HT SoftHyssopBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHyssopBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addHybBlooms(on: root)
        addHybStems(on: root)
        addHybLeaves(on: root)
        addHybBees(on: root)
        addHybDew(on: root)
        addHybGrass(on: root)
        addHybButterfly(on: root)
        addHybStone(on: root)
        addHybSoil(on: root)
        addHybCloth(on: root)
        addHybBase(on: root)
        addHybShadow(on: root)
        polishSoftHyssopBloomMaterials(on: root)
    }

    private static func addHybBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHybBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHybBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHyssopBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHybStems(on root: SCNNode) {
        if root.childNode(withName: "htHybStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHybStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHyssopBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHybLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHybLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHybLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHyssopBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.42)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHybBees(on root: SCNNode) {
        if root.childNode(withName: "htHybBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHybBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHyssopBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.57)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHybDew(on root: SCNNode) {
        if root.childNode(withName: "htHybDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHybDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHyssopBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.52)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHybGrass(on root: SCNNode) {
        if root.childNode(withName: "htHybGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHybGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHyssopBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.37)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHybButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHybButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHybButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHyssopBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHybStone(on root: SCNNode) {
        if root.childNode(withName: "htHybStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHybStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHyssopBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.62)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHybSoil(on root: SCNNode) {
        if root.childNode(withName: "htHybSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHybSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHyssopBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHybCloth(on root: SCNNode) {
        if root.childNode(withName: "htHybCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHybCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHyssopBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHybBase(on root: SCNNode) {
        if root.childNode(withName: "htHybBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHybBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHyssopBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHybShadow(on root: SCNNode) {
        if root.childNode(withName: "htHybShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHybShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHyssopBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHyssopBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
