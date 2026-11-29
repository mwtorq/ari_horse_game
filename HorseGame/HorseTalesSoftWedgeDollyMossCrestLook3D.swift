import SceneKit
import UIKit

/// Soft HT SoftWedgeDollyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWedgeDollyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUPBlooms(on: root)
        addEUPStems(on: root)
        addEUPLeaves(on: root)
        addEUPBees(on: root)
        addEUPDew(on: root)
        addEUPGrass(on: root)
        addEUPButterfly(on: root)
        addEUPStone(on: root)
        addEUPSoil(on: root)
        addEUPCloth(on: root)
        addEUPBase(on: root)
        addEUPShadow(on: root)
        polishSoftWedgeDollyMossCrestMaterials(on: root)
    }

    private static func addEUPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWedgeDollyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUPStems(on root: SCNNode) {
        if root.childNode(withName: "htEUPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWedgeDollyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWedgeDollyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUPBees(on root: SCNNode) {
        if root.childNode(withName: "htEUPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWedgeDollyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUPDew(on root: SCNNode) {
        if root.childNode(withName: "htEUPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWedgeDollyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWedgeDollyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWedgeDollyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUPStone(on root: SCNNode) {
        if root.childNode(withName: "htEUPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWedgeDollyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEUPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWedgeDollyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEUPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWedgeDollyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUPBase(on root: SCNNode) {
        if root.childNode(withName: "htEUPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWedgeDollyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWedgeDollyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWedgeDollyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
