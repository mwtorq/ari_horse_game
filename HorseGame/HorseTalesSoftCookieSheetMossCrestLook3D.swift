import SceneKit
import UIKit

/// Soft HT SoftCookieSheetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCookieSheetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAeqBlooms(on: root)
        addAeqStems(on: root)
        addAeqLeaves(on: root)
        addAeqBees(on: root)
        addAeqDew(on: root)
        addAeqGrass(on: root)
        addAeqButterfly(on: root)
        addAeqStone(on: root)
        addAeqSoil(on: root)
        addAeqCloth(on: root)
        addAeqBase(on: root)
        addAeqShadow(on: root)
        polishSoftCookieSheetMossCrestMaterials(on: root)
    }

    private static func addAeqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAeqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeqBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCookieSheetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAeqStems(on root: SCNNode) {
        if root.childNode(withName: "htAeqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeqStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCookieSheetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAeqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAeqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeqLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCookieSheetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAeqBees(on root: SCNNode) {
        if root.childNode(withName: "htAeqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeqBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCookieSheetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAeqDew(on root: SCNNode) {
        if root.childNode(withName: "htAeqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeqDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCookieSheetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAeqGrass(on root: SCNNode) {
        if root.childNode(withName: "htAeqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeqGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCookieSheetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAeqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAeqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeqButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCookieSheetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAeqStone(on root: SCNNode) {
        if root.childNode(withName: "htAeqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeqStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCookieSheetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAeqSoil(on root: SCNNode) {
        if root.childNode(withName: "htAeqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeqSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCookieSheetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAeqCloth(on root: SCNNode) {
        if root.childNode(withName: "htAeqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeqCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCookieSheetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAeqBase(on root: SCNNode) {
        if root.childNode(withName: "htAeqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeqBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCookieSheetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAeqShadow(on root: SCNNode) {
        if root.childNode(withName: "htAeqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeqShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCookieSheetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCookieSheetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
