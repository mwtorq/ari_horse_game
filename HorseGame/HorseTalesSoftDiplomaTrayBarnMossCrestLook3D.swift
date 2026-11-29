import SceneKit
import UIKit

/// Soft HT SoftDiplomaTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOPBlooms(on: root)
        addJOPStems(on: root)
        addJOPLeaves(on: root)
        addJOPBees(on: root)
        addJOPDew(on: root)
        addJOPGrass(on: root)
        addJOPButterfly(on: root)
        addJOPStone(on: root)
        addJOPSoil(on: root)
        addJOPCloth(on: root)
        addJOPBase(on: root)
        addJOPShadow(on: root)
        polishSoftDiplomaTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJOPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOPStems(on root: SCNNode) {
        if root.childNode(withName: "htJOPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOPBees(on root: SCNNode) {
        if root.childNode(withName: "htJOPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOPDew(on root: SCNNode) {
        if root.childNode(withName: "htJOPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOPStone(on root: SCNNode) {
        if root.childNode(withName: "htJOPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiplomaTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiplomaTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOPBase(on root: SCNNode) {
        if root.childNode(withName: "htJOPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiplomaTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDiplomaTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
