import SceneKit
import UIKit

/// Soft HT SoftPattypan accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPattypanLook3D {

    static func applyAll(on root: SCNNode) {{

        addPtpBlooms(on: root)
        addPtpStems(on: root)
        addPtpLeaves(on: root)
        addPtpBees(on: root)
        addPtpDew(on: root)
        addPtpGrass(on: root)
        addPtpButterfly(on: root)
        addPtpStone(on: root)
        addPtpSoil(on: root)
        addPtpCloth(on: root)
        addPtpBase(on: root)
        addPtpShadow(on: root)
        polishSoftPattypanMaterials(on: root)
    }

    private static func addPtpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPtpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPattypanBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtpStems(on root: SCNNode) {
        if root.childNode(withName: "htPtpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPattypanStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPtpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPtpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPattypanLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPtpBees(on root: SCNNode) {
        if root.childNode(withName: "htPtpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPattypanBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtpDew(on root: SCNNode) {
        if root.childNode(withName: "htPtpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPattypanDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPtpGrass(on root: SCNNode) {
        if root.childNode(withName: "htPtpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPattypanGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPtpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPtpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPattypanButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPtpStone(on root: SCNNode) {
        if root.childNode(withName: "htPtpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPattypanStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPtpSoil(on root: SCNNode) {
        if root.childNode(withName: "htPtpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPattypanSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPtpCloth(on root: SCNNode) {
        if root.childNode(withName: "htPtpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPattypanCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPtpBase(on root: SCNNode) {
        if root.childNode(withName: "htPtpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPattypanBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPtpShadow(on root: SCNNode) {
        if root.childNode(withName: "htPtpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPtpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPattypanShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPattypanMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
