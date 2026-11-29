import SceneKit
import UIKit

/// Soft HT SoftDitchbankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDitchbankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJbiBlooms(on: root)
        addJbiStems(on: root)
        addJbiLeaves(on: root)
        addJbiBees(on: root)
        addJbiDew(on: root)
        addJbiGrass(on: root)
        addJbiButterfly(on: root)
        addJbiStone(on: root)
        addJbiSoil(on: root)
        addJbiCloth(on: root)
        addJbiBase(on: root)
        addJbiShadow(on: root)
        polishSoftDitchbankMossCrestMaterials(on: root)
    }

    private static func addJbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDitchbankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJbiStems(on root: SCNNode) {
        if root.childNode(withName: "htJbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDitchbankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDitchbankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJbiBees(on root: SCNNode) {
        if root.childNode(withName: "htJbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDitchbankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJbiDew(on root: SCNNode) {
        if root.childNode(withName: "htJbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDitchbankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htJbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDitchbankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDitchbankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJbiStone(on root: SCNNode) {
        if root.childNode(withName: "htJbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDitchbankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htJbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDitchbankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htJbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDitchbankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJbiBase(on root: SCNNode) {
        if root.childNode(withName: "htJbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDitchbankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htJbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJbiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDitchbankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDitchbankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
