import SceneKit
import UIKit

/// Soft HT SoftTrailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTrdBlooms(on: root)
        addTrdStems(on: root)
        addTrdLeaves(on: root)
        addTrdBees(on: root)
        addTrdDew(on: root)
        addTrdGrass(on: root)
        addTrdButterfly(on: root)
        addTrdStone(on: root)
        addTrdSoil(on: root)
        addTrdCloth(on: root)
        addTrdBase(on: root)
        addTrdShadow(on: root)
        polishSoftTrailMossCrestMaterials(on: root)
    }

    private static func addTrdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTrdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrdBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrdStems(on root: SCNNode) {
        if root.childNode(withName: "htTrdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrdStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTrdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrdLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTrdBees(on root: SCNNode) {
        if root.childNode(withName: "htTrdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrdBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrdDew(on root: SCNNode) {
        if root.childNode(withName: "htTrdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrdDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTrdGrass(on root: SCNNode) {
        if root.childNode(withName: "htTrdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrdGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTrdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTrdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrdButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrdStone(on root: SCNNode) {
        if root.childNode(withName: "htTrdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrdStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrdSoil(on root: SCNNode) {
        if root.childNode(withName: "htTrdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrdSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrdCloth(on root: SCNNode) {
        if root.childNode(withName: "htTrdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrdCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrdBase(on root: SCNNode) {
        if root.childNode(withName: "htTrdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrdBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrdShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrdShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTrailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
