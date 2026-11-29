import SceneKit
import UIKit

/// Soft HT SoftWetMeadowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWetMeadowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJimBlooms(on: root)
        addJimStems(on: root)
        addJimLeaves(on: root)
        addJimBees(on: root)
        addJimDew(on: root)
        addJimGrass(on: root)
        addJimButterfly(on: root)
        addJimStone(on: root)
        addJimSoil(on: root)
        addJimCloth(on: root)
        addJimBase(on: root)
        addJimShadow(on: root)
        polishSoftWetMeadowMossCrestMaterials(on: root)
    }

    private static func addJimBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJimBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJimBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWetMeadowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJimStems(on root: SCNNode) {
        if root.childNode(withName: "htJimStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJimStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWetMeadowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJimLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJimLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJimLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWetMeadowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJimBees(on root: SCNNode) {
        if root.childNode(withName: "htJimBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJimBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWetMeadowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJimDew(on root: SCNNode) {
        if root.childNode(withName: "htJimDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJimDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWetMeadowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJimGrass(on root: SCNNode) {
        if root.childNode(withName: "htJimGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJimGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWetMeadowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJimButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJimButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJimButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWetMeadowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJimStone(on root: SCNNode) {
        if root.childNode(withName: "htJimStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJimStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWetMeadowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJimSoil(on root: SCNNode) {
        if root.childNode(withName: "htJimSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJimSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWetMeadowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJimCloth(on root: SCNNode) {
        if root.childNode(withName: "htJimCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJimCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWetMeadowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJimBase(on root: SCNNode) {
        if root.childNode(withName: "htJimBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJimBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWetMeadowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJimShadow(on root: SCNNode) {
        if root.childNode(withName: "htJimShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJimShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWetMeadowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWetMeadowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
