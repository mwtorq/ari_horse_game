import SceneKit
import UIKit

/// Soft HT SoftLaurelFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEPBlooms(on: root)
        addJEPStems(on: root)
        addJEPLeaves(on: root)
        addJEPBees(on: root)
        addJEPDew(on: root)
        addJEPGrass(on: root)
        addJEPButterfly(on: root)
        addJEPStone(on: root)
        addJEPSoil(on: root)
        addJEPCloth(on: root)
        addJEPBase(on: root)
        addJEPShadow(on: root)
        polishSoftLaurelFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJEPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEPStems(on root: SCNNode) {
        if root.childNode(withName: "htJEPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEPBees(on root: SCNNode) {
        if root.childNode(withName: "htJEPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEPDew(on root: SCNNode) {
        if root.childNode(withName: "htJEPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEPStone(on root: SCNNode) {
        if root.childNode(withName: "htJEPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJEPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLaurelFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJEPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLaurelFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEPBase(on root: SCNNode) {
        if root.childNode(withName: "htJEPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLaurelFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLaurelFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
