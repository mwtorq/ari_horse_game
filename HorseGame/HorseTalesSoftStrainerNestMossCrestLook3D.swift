import SceneKit
import UIKit

/// Soft HT SoftStrainerNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrainerNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVPBlooms(on: root)
        addDVPStems(on: root)
        addDVPLeaves(on: root)
        addDVPBees(on: root)
        addDVPDew(on: root)
        addDVPGrass(on: root)
        addDVPButterfly(on: root)
        addDVPStone(on: root)
        addDVPSoil(on: root)
        addDVPCloth(on: root)
        addDVPBase(on: root)
        addDVPShadow(on: root)
        polishSoftStrainerNestMossCrestMaterials(on: root)
    }

    private static func addDVPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrainerNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVPStems(on root: SCNNode) {
        if root.childNode(withName: "htDVPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrainerNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrainerNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVPBees(on root: SCNNode) {
        if root.childNode(withName: "htDVPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrainerNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVPDew(on root: SCNNode) {
        if root.childNode(withName: "htDVPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrainerNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrainerNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrainerNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVPStone(on root: SCNNode) {
        if root.childNode(withName: "htDVPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrainerNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStrainerNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStrainerNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVPBase(on root: SCNNode) {
        if root.childNode(withName: "htDVPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStrainerNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStrainerNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrainerNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
