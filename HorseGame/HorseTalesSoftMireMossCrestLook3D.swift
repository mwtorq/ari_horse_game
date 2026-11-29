import SceneKit
import UIKit

/// Soft HT SoftMireMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMireMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMitBlooms(on: root)
        addMitStems(on: root)
        addMitLeaves(on: root)
        addMitBees(on: root)
        addMitDew(on: root)
        addMitGrass(on: root)
        addMitButterfly(on: root)
        addMitStone(on: root)
        addMitSoil(on: root)
        addMitCloth(on: root)
        addMitBase(on: root)
        addMitShadow(on: root)
        polishSoftMireMossCrestMaterials(on: root)
    }

    private static func addMitBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMitBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMitBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMireMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMitStems(on root: SCNNode) {
        if root.childNode(withName: "htMitStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMitStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMireMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMitLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMitLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMitLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMireMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMitBees(on root: SCNNode) {
        if root.childNode(withName: "htMitBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMitBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMireMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMitDew(on root: SCNNode) {
        if root.childNode(withName: "htMitDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMitDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMireMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMitGrass(on root: SCNNode) {
        if root.childNode(withName: "htMitGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMitGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMireMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMitButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMitButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMitButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMireMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMitStone(on root: SCNNode) {
        if root.childNode(withName: "htMitStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMitStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMireMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMitSoil(on root: SCNNode) {
        if root.childNode(withName: "htMitSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMitSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMireMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMitCloth(on root: SCNNode) {
        if root.childNode(withName: "htMitCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMitCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMireMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMitBase(on root: SCNNode) {
        if root.childNode(withName: "htMitBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMitBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMireMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMitShadow(on root: SCNNode) {
        if root.childNode(withName: "htMitShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMitShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMireMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMireMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
