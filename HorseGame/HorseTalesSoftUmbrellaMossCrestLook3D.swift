import SceneKit
import UIKit

/// Soft HT SoftUmbrellaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUmbrellaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPbiBlooms(on: root)
        addPbiStems(on: root)
        addPbiLeaves(on: root)
        addPbiBees(on: root)
        addPbiDew(on: root)
        addPbiGrass(on: root)
        addPbiButterfly(on: root)
        addPbiStone(on: root)
        addPbiSoil(on: root)
        addPbiCloth(on: root)
        addPbiBase(on: root)
        addPbiShadow(on: root)
        polishSoftUmbrellaMossCrestMaterials(on: root)
    }

    private static func addPbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softUmbrellaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbiStems(on root: SCNNode) {
        if root.childNode(withName: "htPbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softUmbrellaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softUmbrellaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPbiBees(on root: SCNNode) {
        if root.childNode(withName: "htPbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softUmbrellaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbiDew(on root: SCNNode) {
        if root.childNode(withName: "htPbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softUmbrellaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htPbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softUmbrellaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softUmbrellaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPbiStone(on root: SCNNode) {
        if root.childNode(withName: "htPbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softUmbrellaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htPbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softUmbrellaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htPbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softUmbrellaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbiBase(on root: SCNNode) {
        if root.childNode(withName: "htPbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softUmbrellaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htPbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPbiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softUmbrellaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUmbrellaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
