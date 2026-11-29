import SceneKit
import UIKit

/// Soft HT SoftSpoolSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBPBlooms(on: root)
        addKBPStems(on: root)
        addKBPLeaves(on: root)
        addKBPBees(on: root)
        addKBPDew(on: root)
        addKBPGrass(on: root)
        addKBPButterfly(on: root)
        addKBPStone(on: root)
        addKBPSoil(on: root)
        addKBPCloth(on: root)
        addKBPBase(on: root)
        addKBPShadow(on: root)
        polishSoftSpoolSignBarnMossCrestMaterials(on: root)
    }

    private static func addKBPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBPStems(on root: SCNNode) {
        if root.childNode(withName: "htKBPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBPBees(on root: SCNNode) {
        if root.childNode(withName: "htKBPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBPDew(on root: SCNNode) {
        if root.childNode(withName: "htKBPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBPGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBPStone(on root: SCNNode) {
        if root.childNode(withName: "htKBPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBPSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpoolSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBPCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpoolSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBPBase(on root: SCNNode) {
        if root.childNode(withName: "htKBPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpoolSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBPShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpoolSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
