import SceneKit
import UIKit

/// Soft HT SoftTrophyDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPPBlooms(on: root)
        addIPPStems(on: root)
        addIPPLeaves(on: root)
        addIPPBees(on: root)
        addIPPDew(on: root)
        addIPPGrass(on: root)
        addIPPButterfly(on: root)
        addIPPStone(on: root)
        addIPPSoil(on: root)
        addIPPCloth(on: root)
        addIPPBase(on: root)
        addIPPShadow(on: root)
        polishSoftTrophyDryBarnMossCrestMaterials(on: root)
    }

    private static func addIPPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPPStems(on root: SCNNode) {
        if root.childNode(withName: "htIPPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPPBees(on root: SCNNode) {
        if root.childNode(withName: "htIPPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPPDew(on root: SCNNode) {
        if root.childNode(withName: "htIPPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPPStone(on root: SCNNode) {
        if root.childNode(withName: "htIPPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrophyDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrophyDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPPBase(on root: SCNNode) {
        if root.childNode(withName: "htIPPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrophyDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrophyDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
