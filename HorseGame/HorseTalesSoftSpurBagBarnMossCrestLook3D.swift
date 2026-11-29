import SceneKit
import UIKit

/// Soft HT SoftSpurBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBPBlooms(on: root)
        addIBPStems(on: root)
        addIBPLeaves(on: root)
        addIBPBees(on: root)
        addIBPDew(on: root)
        addIBPGrass(on: root)
        addIBPButterfly(on: root)
        addIBPStone(on: root)
        addIBPSoil(on: root)
        addIBPCloth(on: root)
        addIBPBase(on: root)
        addIBPShadow(on: root)
        polishSoftSpurBagBarnMossCrestMaterials(on: root)
    }

    private static func addIBPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBPStems(on root: SCNNode) {
        if root.childNode(withName: "htIBPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBPBees(on root: SCNNode) {
        if root.childNode(withName: "htIBPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBPDew(on root: SCNNode) {
        if root.childNode(withName: "htIBPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBPStone(on root: SCNNode) {
        if root.childNode(withName: "htIBPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpurBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpurBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBPBase(on root: SCNNode) {
        if root.childNode(withName: "htIBPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpurBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpurBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
