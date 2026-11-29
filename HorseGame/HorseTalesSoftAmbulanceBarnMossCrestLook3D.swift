import SceneKit
import UIKit

/// Soft HT SoftAmbulanceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAmbulanceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJPBlooms(on: root)
        addGJPStems(on: root)
        addGJPLeaves(on: root)
        addGJPBees(on: root)
        addGJPDew(on: root)
        addGJPGrass(on: root)
        addGJPButterfly(on: root)
        addGJPStone(on: root)
        addGJPSoil(on: root)
        addGJPCloth(on: root)
        addGJPBase(on: root)
        addGJPShadow(on: root)
        polishSoftAmbulanceBarnMossCrestMaterials(on: root)
    }

    private static func addGJPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softAmbulanceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJPStems(on root: SCNNode) {
        if root.childNode(withName: "htGJPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softAmbulanceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softAmbulanceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJPBees(on root: SCNNode) {
        if root.childNode(withName: "htGJPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softAmbulanceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJPDew(on root: SCNNode) {
        if root.childNode(withName: "htGJPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softAmbulanceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softAmbulanceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softAmbulanceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJPStone(on root: SCNNode) {
        if root.childNode(withName: "htGJPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softAmbulanceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAmbulanceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAmbulanceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJPBase(on root: SCNNode) {
        if root.childNode(withName: "htGJPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAmbulanceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAmbulanceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAmbulanceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
