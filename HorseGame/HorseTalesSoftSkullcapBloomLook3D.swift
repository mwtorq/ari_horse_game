import SceneKit
import UIKit

/// Soft HT SoftSkullcapBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSkullcapBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addSkxBlooms(on: root)
        addSkxStems(on: root)
        addSkxLeaves(on: root)
        addSkxBees(on: root)
        addSkxDew(on: root)
        addSkxGrass(on: root)
        addSkxButterfly(on: root)
        addSkxStone(on: root)
        addSkxSoil(on: root)
        addSkxCloth(on: root)
        addSkxBase(on: root)
        addSkxShadow(on: root)
        polishSoftSkullcapBloomMaterials(on: root)
    }

    private static func addSkxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSkxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSkullcapBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkxStems(on root: SCNNode) {
        if root.childNode(withName: "htSkxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSkullcapBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSkxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSkxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSkullcapBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSkxBees(on root: SCNNode) {
        if root.childNode(withName: "htSkxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSkullcapBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkxDew(on root: SCNNode) {
        if root.childNode(withName: "htSkxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSkullcapBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSkxGrass(on root: SCNNode) {
        if root.childNode(withName: "htSkxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSkullcapBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSkxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSkxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSkullcapBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkxStone(on root: SCNNode) {
        if root.childNode(withName: "htSkxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSkullcapBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSkxSoil(on root: SCNNode) {
        if root.childNode(withName: "htSkxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkullcapBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkxCloth(on root: SCNNode) {
        if root.childNode(withName: "htSkxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkullcapBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkxBase(on root: SCNNode) {
        if root.childNode(withName: "htSkxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkullcapBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkxShadow(on root: SCNNode) {
        if root.childNode(withName: "htSkxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkullcapBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSkullcapBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
