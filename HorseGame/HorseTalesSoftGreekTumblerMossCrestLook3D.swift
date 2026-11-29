import SceneKit
import UIKit

/// Soft HT SoftGreekTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGreekTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBREBlooms(on: root)
        addBREStems(on: root)
        addBRELeaves(on: root)
        addBREBees(on: root)
        addBREDew(on: root)
        addBREGrass(on: root)
        addBREButterfly(on: root)
        addBREStone(on: root)
        addBRESoil(on: root)
        addBRECloth(on: root)
        addBREBase(on: root)
        addBREShadow(on: root)
        polishSoftGreekTumblerMossCrestMaterials(on: root)
    }

    private static func addBREBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBREBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBREBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGreekTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBREStems(on root: SCNNode) {
        if root.childNode(withName: "htBREStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBREStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGreekTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRELeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGreekTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBREBees(on root: SCNNode) {
        if root.childNode(withName: "htBREBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBREBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGreekTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBREDew(on root: SCNNode) {
        if root.childNode(withName: "htBREDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBREDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGreekTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBREGrass(on root: SCNNode) {
        if root.childNode(withName: "htBREGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBREGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGreekTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBREButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBREButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBREButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGreekTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBREStone(on root: SCNNode) {
        if root.childNode(withName: "htBREStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBREStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGreekTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRESoil(on root: SCNNode) {
        if root.childNode(withName: "htBRESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGreekTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRECloth(on root: SCNNode) {
        if root.childNode(withName: "htBRECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGreekTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBREBase(on root: SCNNode) {
        if root.childNode(withName: "htBREBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBREBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGreekTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBREShadow(on root: SCNNode) {
        if root.childNode(withName: "htBREShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBREShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGreekTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGreekTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
