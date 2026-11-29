import SceneKit
import UIKit

/// Soft HT SoftBostonIvyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBostonIvyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBcrBlooms(on: root)
        addBcrStems(on: root)
        addBcrLeaves(on: root)
        addBcrBees(on: root)
        addBcrDew(on: root)
        addBcrGrass(on: root)
        addBcrButterfly(on: root)
        addBcrStone(on: root)
        addBcrSoil(on: root)
        addBcrCloth(on: root)
        addBcrBase(on: root)
        addBcrShadow(on: root)
        polishSoftBostonIvyMossCrestMaterials(on: root)
    }

    private static func addBcrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBcrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcrBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBostonIvyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBcrStems(on root: SCNNode) {
        if root.childNode(withName: "htBcrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcrStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBostonIvyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBcrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBcrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcrLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBostonIvyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBcrBees(on root: SCNNode) {
        if root.childNode(withName: "htBcrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcrBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBostonIvyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBcrDew(on root: SCNNode) {
        if root.childNode(withName: "htBcrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcrDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBostonIvyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBcrGrass(on root: SCNNode) {
        if root.childNode(withName: "htBcrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcrGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBostonIvyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBcrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBcrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcrButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBostonIvyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBcrStone(on root: SCNNode) {
        if root.childNode(withName: "htBcrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcrStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBostonIvyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBcrSoil(on root: SCNNode) {
        if root.childNode(withName: "htBcrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcrSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBostonIvyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBcrCloth(on root: SCNNode) {
        if root.childNode(withName: "htBcrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcrCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBostonIvyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBcrBase(on root: SCNNode) {
        if root.childNode(withName: "htBcrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcrBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBostonIvyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBcrShadow(on root: SCNNode) {
        if root.childNode(withName: "htBcrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBcrShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBostonIvyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBostonIvyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
