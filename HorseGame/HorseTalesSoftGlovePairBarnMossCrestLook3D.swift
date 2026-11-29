import SceneKit
import UIKit

/// Soft HT SoftGlovePairBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlovePairBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEPBlooms(on: root)
        addIEPStems(on: root)
        addIEPLeaves(on: root)
        addIEPBees(on: root)
        addIEPDew(on: root)
        addIEPGrass(on: root)
        addIEPButterfly(on: root)
        addIEPStone(on: root)
        addIEPSoil(on: root)
        addIEPCloth(on: root)
        addIEPBase(on: root)
        addIEPShadow(on: root)
        polishSoftGlovePairBarnMossCrestMaterials(on: root)
    }

    private static func addIEPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlovePairBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEPStems(on root: SCNNode) {
        if root.childNode(withName: "htIEPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlovePairBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlovePairBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEPBees(on root: SCNNode) {
        if root.childNode(withName: "htIEPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlovePairBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEPDew(on root: SCNNode) {
        if root.childNode(withName: "htIEPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlovePairBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlovePairBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlovePairBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEPStone(on root: SCNNode) {
        if root.childNode(withName: "htIEPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlovePairBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIEPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGlovePairBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIEPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGlovePairBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEPBase(on root: SCNNode) {
        if root.childNode(withName: "htIEPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGlovePairBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGlovePairBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlovePairBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
