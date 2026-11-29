import SceneKit
import UIKit

/// Soft HT SoftEnglishCarrierMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEnglishCarrierMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPOBlooms(on: root)
        addBPOStems(on: root)
        addBPOLeaves(on: root)
        addBPOBees(on: root)
        addBPODew(on: root)
        addBPOGrass(on: root)
        addBPOButterfly(on: root)
        addBPOStone(on: root)
        addBPOSoil(on: root)
        addBPOCloth(on: root)
        addBPOBase(on: root)
        addBPOShadow(on: root)
        polishSoftEnglishCarrierMossCrestMaterials(on: root)
    }

    private static func addBPOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPOBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softEnglishCarrierMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPOStems(on root: SCNNode) {
        if root.childNode(withName: "htBPOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPOStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softEnglishCarrierMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPOLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softEnglishCarrierMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPOBees(on root: SCNNode) {
        if root.childNode(withName: "htBPOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPOBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softEnglishCarrierMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPODew(on root: SCNNode) {
        if root.childNode(withName: "htBPODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPODew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softEnglishCarrierMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPOGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softEnglishCarrierMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPOButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softEnglishCarrierMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPOStone(on root: SCNNode) {
        if root.childNode(withName: "htBPOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPOStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softEnglishCarrierMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPOSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEnglishCarrierMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPOCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEnglishCarrierMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPOBase(on root: SCNNode) {
        if root.childNode(withName: "htBPOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPOBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEnglishCarrierMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPOShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEnglishCarrierMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEnglishCarrierMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
