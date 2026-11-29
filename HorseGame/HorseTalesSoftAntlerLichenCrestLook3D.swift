import SceneKit
import UIKit

/// Soft HT SoftAntlerLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAntlerLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQsiBlooms(on: root)
        addQsiStems(on: root)
        addQsiLeaves(on: root)
        addQsiBees(on: root)
        addQsiDew(on: root)
        addQsiGrass(on: root)
        addQsiButterfly(on: root)
        addQsiStone(on: root)
        addQsiSoil(on: root)
        addQsiCloth(on: root)
        addQsiBase(on: root)
        addQsiShadow(on: root)
        polishSoftAntlerLichenCrestMaterials(on: root)
    }

    private static func addQsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAntlerLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQsiStems(on root: SCNNode) {
        if root.childNode(withName: "htQsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAntlerLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAntlerLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQsiBees(on root: SCNNode) {
        if root.childNode(withName: "htQsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAntlerLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQsiDew(on root: SCNNode) {
        if root.childNode(withName: "htQsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAntlerLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htQsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAntlerLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAntlerLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQsiStone(on root: SCNNode) {
        if root.childNode(withName: "htQsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAntlerLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htQsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAntlerLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htQsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAntlerLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQsiBase(on root: SCNNode) {
        if root.childNode(withName: "htQsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAntlerLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htQsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAntlerLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAntlerLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
