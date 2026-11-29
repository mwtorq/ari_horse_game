import SceneKit
import UIKit

/// Soft HT SoftPennantShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVPBlooms(on: root)
        addIVPStems(on: root)
        addIVPLeaves(on: root)
        addIVPBees(on: root)
        addIVPDew(on: root)
        addIVPGrass(on: root)
        addIVPButterfly(on: root)
        addIVPStone(on: root)
        addIVPSoil(on: root)
        addIVPCloth(on: root)
        addIVPBase(on: root)
        addIVPShadow(on: root)
        polishSoftPennantShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIVPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVPStems(on root: SCNNode) {
        if root.childNode(withName: "htIVPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVPBees(on root: SCNNode) {
        if root.childNode(withName: "htIVPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVPDew(on root: SCNNode) {
        if root.childNode(withName: "htIVPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVPStone(on root: SCNNode) {
        if root.childNode(withName: "htIVPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPennantShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPennantShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVPBase(on root: SCNNode) {
        if root.childNode(withName: "htIVPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPennantShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPennantShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
