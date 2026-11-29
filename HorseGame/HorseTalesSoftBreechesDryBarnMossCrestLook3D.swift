import SceneKit
import UIKit

/// Soft HT SoftBreechesDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIIBlooms(on: root)
        addIIIStems(on: root)
        addIIILeaves(on: root)
        addIIIBees(on: root)
        addIIIDew(on: root)
        addIIIGrass(on: root)
        addIIIButterfly(on: root)
        addIIIStone(on: root)
        addIIISoil(on: root)
        addIIICloth(on: root)
        addIIIBase(on: root)
        addIIIShadow(on: root)
        polishSoftBreechesDryBarnMossCrestMaterials(on: root)
    }

    private static func addIIIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIIStems(on root: SCNNode) {
        if root.childNode(withName: "htIIIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIIBees(on root: SCNNode) {
        if root.childNode(withName: "htIIIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIIDew(on root: SCNNode) {
        if root.childNode(withName: "htIIIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIIStone(on root: SCNNode) {
        if root.childNode(withName: "htIIIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIISoil(on root: SCNNode) {
        if root.childNode(withName: "htIIISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreechesDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIICloth(on root: SCNNode) {
        if root.childNode(withName: "htIIICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreechesDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIIBase(on root: SCNNode) {
        if root.childNode(withName: "htIIIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreechesDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreechesDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
