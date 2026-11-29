import SceneKit
import UIKit

/// Soft HT WaterstriderSkip accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWaterstriderSkipLook3D {

    static func applyAll(on root: SCNNode) {
        addWskBlooms(on: root)
        addWskStems(on: root)
        addWskLeaves(on: root)
        addWskBees(on: root)
        addWskDew(on: root)
        addWskGrass(on: root)
        addWskButterfly(on: root)
        addWskStone(on: root)
        addWskSoil(on: root)
        addWskCloth(on: root)
        addWskBase(on: root)
        addWskShadow(on: root)
        polishWaterstriderSkipMaterials(on: root)
    }

    private static func addWskBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWskBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWskBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.waterstriderSkipBloom(index: i)
            b.position = SCNVector3(p.x + 0.2 + Float(i % 4) * 0.12, 0.06, p.z + -0.7 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWskStems(on root: SCNNode) {
        if root.childNode(withName: "htWskStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWskStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.waterstriderSkipStem(index: i)
            st.position = SCNVector3(p.x + 0.2 + Float(i % 4) * 0.12, 0.03, p.z + -0.7 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWskLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWskLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWskLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.waterstriderSkipLeaf(index: i)
            l.position = SCNVector3(p.x + 0.15000000000000002 + Float(i) * 0.12, 0.09, p.z + -0.75)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWskBees(on root: SCNNode) {
        if root.childNode(withName: "htWskBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWskBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.waterstriderSkipBee(index: i)
            b.position = SCNVector3(p.x + 0.30000000000000004 + Float(i) * 0.12, 0.14, p.z + -0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWskDew(on root: SCNNode) {
        if root.childNode(withName: "htWskDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWskDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.waterstriderSkipDew(index: i)
            d.position = SCNVector3(p.x + 0.25 + Float(i) * 0.08, 0.04, p.z + -0.6499999999999999)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWskGrass(on root: SCNNode) {
        if root.childNode(withName: "htWskGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWskGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.waterstriderSkipGrass(index: i)
            g.position = SCNVector3(p.x + 0.1 + Float(i) * 0.1, 0.08, p.z + -0.7999999999999999)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWskButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWskButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWskButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.waterstriderSkipButterfly(index: i)
            b.position = SCNVector3(p.x + 0.35 + Float(i) * 0.2, 0.2, p.z + -0.5499999999999999)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWskStone(on root: SCNNode) {
        if root.childNode(withName: "htWskStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWskStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.waterstriderSkipStone(index: i)
            st.position = SCNVector3(p.x + 0.05000000000000002 + Float(i) * 0.18, 0.05, p.z + -0.5499999999999999)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWskSoil(on root: SCNNode) {
        if root.childNode(withName: "htWskSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWskSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.waterstriderSkipSoil()
        so.position = SCNVector3(p.x + 0.35, 0.03, p.z + -0.6499999999999999)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addWskCloth(on root: SCNNode) {
        if root.childNode(withName: "htWskCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWskCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.waterstriderSkipCloth()
        c.position = SCNVector3(p.x + 0.35, 0.04, p.z + -0.6499999999999999)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addWskBase(on root: SCNNode) {
        if root.childNode(withName: "htWskBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWskBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.waterstriderSkipBase()
        b.position = SCNVector3(p.x + 0.35, 0.01, p.z + -0.6499999999999999)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addWskShadow(on root: SCNNode) {
        if root.childNode(withName: "htWskShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWskShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.waterstriderSkipShadow()
        sh.position = SCNVector3(p.x + 0.35, 0.005, p.z + -0.6499999999999999)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishWaterstriderSkipMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
