import SceneKit
import UIKit

/// Soft HT SoftLaurelSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDPBlooms(on: root)
        addJDPStems(on: root)
        addJDPLeaves(on: root)
        addJDPBees(on: root)
        addJDPDew(on: root)
        addJDPGrass(on: root)
        addJDPButterfly(on: root)
        addJDPStone(on: root)
        addJDPSoil(on: root)
        addJDPCloth(on: root)
        addJDPBase(on: root)
        addJDPShadow(on: root)
        polishSoftLaurelSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJDPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDPStems(on root: SCNNode) {
        if root.childNode(withName: "htJDPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDPBees(on root: SCNNode) {
        if root.childNode(withName: "htJDPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDPDew(on root: SCNNode) {
        if root.childNode(withName: "htJDPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDPStone(on root: SCNNode) {
        if root.childNode(withName: "htJDPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDPBase(on root: SCNNode) {
        if root.childNode(withName: "htJDPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLaurelSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
