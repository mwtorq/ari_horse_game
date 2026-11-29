import SceneKit
import UIKit

/// Soft HT SoftEntryNumberMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEntryNumberMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDPBlooms(on: root)
        addBDPStems(on: root)
        addBDPLeaves(on: root)
        addBDPBees(on: root)
        addBDPDew(on: root)
        addBDPGrass(on: root)
        addBDPButterfly(on: root)
        addBDPStone(on: root)
        addBDPSoil(on: root)
        addBDPCloth(on: root)
        addBDPBase(on: root)
        addBDPShadow(on: root)
        polishSoftEntryNumberMossCrestMaterials(on: root)
    }

    private static func addBDPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEntryNumberMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDPStems(on root: SCNNode) {
        if root.childNode(withName: "htBDPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEntryNumberMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEntryNumberMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDPBees(on root: SCNNode) {
        if root.childNode(withName: "htBDPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEntryNumberMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDPDew(on root: SCNNode) {
        if root.childNode(withName: "htBDPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEntryNumberMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEntryNumberMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEntryNumberMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDPStone(on root: SCNNode) {
        if root.childNode(withName: "htBDPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEntryNumberMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEntryNumberMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEntryNumberMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDPBase(on root: SCNNode) {
        if root.childNode(withName: "htBDPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEntryNumberMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEntryNumberMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEntryNumberMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
