import SceneKit
import UIKit

/// Soft HT SoftNapkinFoldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNapkinFoldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQnaBlooms(on: root)
        addQnaStems(on: root)
        addQnaLeaves(on: root)
        addQnaBees(on: root)
        addQnaDew(on: root)
        addQnaGrass(on: root)
        addQnaButterfly(on: root)
        addQnaStone(on: root)
        addQnaSoil(on: root)
        addQnaCloth(on: root)
        addQnaBase(on: root)
        addQnaShadow(on: root)
        polishSoftNapkinFoldMossCrestMaterials(on: root)
    }

    private static func addQnaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQnaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnaBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNapkinFoldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQnaStems(on root: SCNNode) {
        if root.childNode(withName: "htQnaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnaStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNapkinFoldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQnaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQnaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnaLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNapkinFoldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQnaBees(on root: SCNNode) {
        if root.childNode(withName: "htQnaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnaBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNapkinFoldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQnaDew(on root: SCNNode) {
        if root.childNode(withName: "htQnaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnaDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNapkinFoldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQnaGrass(on root: SCNNode) {
        if root.childNode(withName: "htQnaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnaGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNapkinFoldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQnaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQnaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnaButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNapkinFoldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQnaStone(on root: SCNNode) {
        if root.childNode(withName: "htQnaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnaStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNapkinFoldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQnaSoil(on root: SCNNode) {
        if root.childNode(withName: "htQnaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnaSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNapkinFoldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQnaCloth(on root: SCNNode) {
        if root.childNode(withName: "htQnaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnaCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNapkinFoldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQnaBase(on root: SCNNode) {
        if root.childNode(withName: "htQnaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnaBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNapkinFoldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQnaShadow(on root: SCNNode) {
        if root.childNode(withName: "htQnaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQnaShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNapkinFoldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNapkinFoldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
