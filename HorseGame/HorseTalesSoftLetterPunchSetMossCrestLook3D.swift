import SceneKit
import UIKit

/// Soft HT SoftLetterPunchSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLetterPunchSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFFBlooms(on: root)
        addEFFStems(on: root)
        addEFFLeaves(on: root)
        addEFFBees(on: root)
        addEFFDew(on: root)
        addEFFGrass(on: root)
        addEFFButterfly(on: root)
        addEFFStone(on: root)
        addEFFSoil(on: root)
        addEFFCloth(on: root)
        addEFFBase(on: root)
        addEFFShadow(on: root)
        polishSoftLetterPunchSetMossCrestMaterials(on: root)
    }

    private static func addEFFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLetterPunchSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFFStems(on root: SCNNode) {
        if root.childNode(withName: "htEFFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLetterPunchSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLetterPunchSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFFBees(on root: SCNNode) {
        if root.childNode(withName: "htEFFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLetterPunchSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFFDew(on root: SCNNode) {
        if root.childNode(withName: "htEFFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLetterPunchSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLetterPunchSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLetterPunchSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFFStone(on root: SCNNode) {
        if root.childNode(withName: "htEFFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLetterPunchSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLetterPunchSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLetterPunchSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFFBase(on root: SCNNode) {
        if root.childNode(withName: "htEFFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLetterPunchSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLetterPunchSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLetterPunchSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
