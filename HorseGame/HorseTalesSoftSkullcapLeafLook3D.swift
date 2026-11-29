import SceneKit
import UIKit

/// Soft HT SoftSkullcapLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSkullcapLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addSkpBlooms(on: root)
        addSkpStems(on: root)
        addSkpLeaves(on: root)
        addSkpBees(on: root)
        addSkpDew(on: root)
        addSkpGrass(on: root)
        addSkpButterfly(on: root)
        addSkpStone(on: root)
        addSkpSoil(on: root)
        addSkpCloth(on: root)
        addSkpBase(on: root)
        addSkpShadow(on: root)
        polishSoftSkullcapLeafMaterials(on: root)
    }

    private static func addSkpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSkpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSkullcapLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkpStems(on root: SCNNode) {
        if root.childNode(withName: "htSkpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSkullcapLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSkpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSkpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSkullcapLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSkpBees(on root: SCNNode) {
        if root.childNode(withName: "htSkpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSkullcapLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkpDew(on root: SCNNode) {
        if root.childNode(withName: "htSkpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSkullcapLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSkpGrass(on root: SCNNode) {
        if root.childNode(withName: "htSkpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSkullcapLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSkpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSkpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSkullcapLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkpStone(on root: SCNNode) {
        if root.childNode(withName: "htSkpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSkullcapLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSkpSoil(on root: SCNNode) {
        if root.childNode(withName: "htSkpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkullcapLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkpCloth(on root: SCNNode) {
        if root.childNode(withName: "htSkpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkullcapLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkpBase(on root: SCNNode) {
        if root.childNode(withName: "htSkpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkullcapLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkpShadow(on root: SCNNode) {
        if root.childNode(withName: "htSkpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSkullcapLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSkullcapLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
