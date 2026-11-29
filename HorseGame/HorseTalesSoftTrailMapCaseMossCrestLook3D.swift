import SceneKit
import UIKit

/// Soft HT SoftTrailMapCaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailMapCaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPigBlooms(on: root)
        addPigStems(on: root)
        addPigLeaves(on: root)
        addPigBees(on: root)
        addPigDew(on: root)
        addPigGrass(on: root)
        addPigButterfly(on: root)
        addPigStone(on: root)
        addPigSoil(on: root)
        addPigCloth(on: root)
        addPigBase(on: root)
        addPigShadow(on: root)
        polishSoftTrailMapCaseMossCrestMaterials(on: root)
    }

    private static func addPigBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPigBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPigBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailMapCaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPigStems(on root: SCNNode) {
        if root.childNode(withName: "htPigStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPigStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailMapCaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPigLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPigLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPigLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailMapCaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPigBees(on root: SCNNode) {
        if root.childNode(withName: "htPigBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPigBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailMapCaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPigDew(on root: SCNNode) {
        if root.childNode(withName: "htPigDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPigDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailMapCaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPigGrass(on root: SCNNode) {
        if root.childNode(withName: "htPigGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPigGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailMapCaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPigButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPigButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPigButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailMapCaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPigStone(on root: SCNNode) {
        if root.childNode(withName: "htPigStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPigStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailMapCaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPigSoil(on root: SCNNode) {
        if root.childNode(withName: "htPigSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPigSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrailMapCaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPigCloth(on root: SCNNode) {
        if root.childNode(withName: "htPigCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPigCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrailMapCaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPigBase(on root: SCNNode) {
        if root.childNode(withName: "htPigBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPigBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrailMapCaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPigShadow(on root: SCNNode) {
        if root.childNode(withName: "htPigShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPigShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrailMapCaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailMapCaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
