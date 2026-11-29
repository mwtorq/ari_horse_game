import SceneKit
import UIKit

/// Soft HT SoftBulgarianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBulgarianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRCBlooms(on: root)
        addBRCStems(on: root)
        addBRCLeaves(on: root)
        addBRCBees(on: root)
        addBRCDew(on: root)
        addBRCGrass(on: root)
        addBRCButterfly(on: root)
        addBRCStone(on: root)
        addBRCSoil(on: root)
        addBRCCloth(on: root)
        addBRCBase(on: root)
        addBRCShadow(on: root)
        polishSoftBulgarianTumblerMossCrestMaterials(on: root)
    }

    private static func addBRCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRCBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBulgarianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRCStems(on root: SCNNode) {
        if root.childNode(withName: "htBRCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRCStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBulgarianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRCLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBulgarianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRCBees(on root: SCNNode) {
        if root.childNode(withName: "htBRCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRCBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBulgarianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRCDew(on root: SCNNode) {
        if root.childNode(withName: "htBRCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRCDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBulgarianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRCGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBulgarianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRCButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBulgarianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRCStone(on root: SCNNode) {
        if root.childNode(withName: "htBRCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRCStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBulgarianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRCSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBulgarianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRCCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBulgarianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRCBase(on root: SCNNode) {
        if root.childNode(withName: "htBRCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRCBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBulgarianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRCShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBulgarianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBulgarianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
