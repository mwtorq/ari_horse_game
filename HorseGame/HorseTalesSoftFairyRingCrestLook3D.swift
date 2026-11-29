import SceneKit
import UIKit

/// Soft HT SoftFairyRingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFairyRingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIccBlooms(on: root)
        addIccStems(on: root)
        addIccLeaves(on: root)
        addIccBees(on: root)
        addIccDew(on: root)
        addIccGrass(on: root)
        addIccButterfly(on: root)
        addIccStone(on: root)
        addIccSoil(on: root)
        addIccCloth(on: root)
        addIccBase(on: root)
        addIccShadow(on: root)
        polishSoftFairyRingCrestMaterials(on: root)
    }

    private static func addIccBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIccBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIccBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFairyRingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIccStems(on root: SCNNode) {
        if root.childNode(withName: "htIccStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIccStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFairyRingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIccLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIccLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIccLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFairyRingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIccBees(on root: SCNNode) {
        if root.childNode(withName: "htIccBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIccBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFairyRingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIccDew(on root: SCNNode) {
        if root.childNode(withName: "htIccDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIccDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFairyRingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIccGrass(on root: SCNNode) {
        if root.childNode(withName: "htIccGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIccGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFairyRingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIccButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIccButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIccButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFairyRingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIccStone(on root: SCNNode) {
        if root.childNode(withName: "htIccStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIccStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFairyRingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIccSoil(on root: SCNNode) {
        if root.childNode(withName: "htIccSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIccSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFairyRingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIccCloth(on root: SCNNode) {
        if root.childNode(withName: "htIccCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIccCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFairyRingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIccBase(on root: SCNNode) {
        if root.childNode(withName: "htIccBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIccBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFairyRingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIccShadow(on root: SCNNode) {
        if root.childNode(withName: "htIccShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIccShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFairyRingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFairyRingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
