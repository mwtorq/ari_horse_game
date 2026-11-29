import SceneKit
import UIKit

/// Soft HT SoftStableDehumMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableDehumMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSPBlooms(on: root)
        addGSPStems(on: root)
        addGSPLeaves(on: root)
        addGSPBees(on: root)
        addGSPDew(on: root)
        addGSPGrass(on: root)
        addGSPButterfly(on: root)
        addGSPStone(on: root)
        addGSPSoil(on: root)
        addGSPCloth(on: root)
        addGSPBase(on: root)
        addGSPShadow(on: root)
        polishSoftStableDehumMossCrestMaterials(on: root)
    }

    private static func addGSPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableDehumMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSPStems(on root: SCNNode) {
        if root.childNode(withName: "htGSPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableDehumMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableDehumMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSPBees(on root: SCNNode) {
        if root.childNode(withName: "htGSPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableDehumMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSPDew(on root: SCNNode) {
        if root.childNode(withName: "htGSPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableDehumMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableDehumMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableDehumMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSPStone(on root: SCNNode) {
        if root.childNode(withName: "htGSPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableDehumMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableDehumMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableDehumMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSPBase(on root: SCNNode) {
        if root.childNode(withName: "htGSPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableDehumMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStableDehumMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableDehumMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
