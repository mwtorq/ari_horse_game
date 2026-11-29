import SceneKit
import UIKit

/// Soft HT SoftMeadowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMeadowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEbiBlooms(on: root)
        addEbiStems(on: root)
        addEbiLeaves(on: root)
        addEbiBees(on: root)
        addEbiDew(on: root)
        addEbiGrass(on: root)
        addEbiButterfly(on: root)
        addEbiStone(on: root)
        addEbiSoil(on: root)
        addEbiCloth(on: root)
        addEbiBase(on: root)
        addEbiShadow(on: root)
        polishSoftMeadowMossCrestMaterials(on: root)
    }

    private static func addEbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMeadowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEbiStems(on root: SCNNode) {
        if root.childNode(withName: "htEbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMeadowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMeadowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEbiBees(on root: SCNNode) {
        if root.childNode(withName: "htEbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMeadowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEbiDew(on root: SCNNode) {
        if root.childNode(withName: "htEbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMeadowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htEbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMeadowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMeadowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEbiStone(on root: SCNNode) {
        if root.childNode(withName: "htEbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMeadowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htEbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMeadowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htEbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMeadowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEbiBase(on root: SCNNode) {
        if root.childNode(withName: "htEbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMeadowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htEbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEbiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMeadowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMeadowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
