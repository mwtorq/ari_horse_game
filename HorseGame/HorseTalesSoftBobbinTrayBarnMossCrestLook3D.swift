import SceneKit
import UIKit

/// Soft HT SoftBobbinTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEPBlooms(on: root)
        addKEPStems(on: root)
        addKEPLeaves(on: root)
        addKEPBees(on: root)
        addKEPDew(on: root)
        addKEPGrass(on: root)
        addKEPButterfly(on: root)
        addKEPStone(on: root)
        addKEPSoil(on: root)
        addKEPCloth(on: root)
        addKEPBase(on: root)
        addKEPShadow(on: root)
        polishSoftBobbinTrayBarnMossCrestMaterials(on: root)
    }

    private static func addKEPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEPStems(on root: SCNNode) {
        if root.childNode(withName: "htKEPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEPBees(on root: SCNNode) {
        if root.childNode(withName: "htKEPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEPDew(on root: SCNNode) {
        if root.childNode(withName: "htKEPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEPGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEPStone(on root: SCNNode) {
        if root.childNode(withName: "htKEPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEPSoil(on root: SCNNode) {
        if root.childNode(withName: "htKEPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBobbinTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEPCloth(on root: SCNNode) {
        if root.childNode(withName: "htKEPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBobbinTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEPBase(on root: SCNNode) {
        if root.childNode(withName: "htKEPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBobbinTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEPShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBobbinTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
