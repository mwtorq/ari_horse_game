import SceneKit
import UIKit

/// Soft HT SoftBarnRubberPaversMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnRubberPaversMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGORBlooms(on: root)
        addGORStems(on: root)
        addGORLeaves(on: root)
        addGORBees(on: root)
        addGORDew(on: root)
        addGORGrass(on: root)
        addGORButterfly(on: root)
        addGORStone(on: root)
        addGORSoil(on: root)
        addGORCloth(on: root)
        addGORBase(on: root)
        addGORShadow(on: root)
        polishSoftBarnRubberPaversMossCrestMaterials(on: root)
    }

    private static func addGORBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGORBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGORBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnRubberPaversMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGORStems(on root: SCNNode) {
        if root.childNode(withName: "htGORStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGORStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnRubberPaversMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGORLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGORLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGORLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnRubberPaversMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGORBees(on root: SCNNode) {
        if root.childNode(withName: "htGORBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGORBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnRubberPaversMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGORDew(on root: SCNNode) {
        if root.childNode(withName: "htGORDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGORDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnRubberPaversMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGORGrass(on root: SCNNode) {
        if root.childNode(withName: "htGORGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGORGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnRubberPaversMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGORButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGORButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGORButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnRubberPaversMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGORStone(on root: SCNNode) {
        if root.childNode(withName: "htGORStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGORStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnRubberPaversMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGORSoil(on root: SCNNode) {
        if root.childNode(withName: "htGORSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGORSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnRubberPaversMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGORCloth(on root: SCNNode) {
        if root.childNode(withName: "htGORCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGORCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnRubberPaversMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGORBase(on root: SCNNode) {
        if root.childNode(withName: "htGORBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGORBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnRubberPaversMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGORShadow(on root: SCNNode) {
        if root.childNode(withName: "htGORShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGORShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnRubberPaversMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnRubberPaversMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
