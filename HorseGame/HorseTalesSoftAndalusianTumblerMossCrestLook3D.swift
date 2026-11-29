import SceneKit
import UIKit

/// Soft HT SoftAndalusianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAndalusianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRRBlooms(on: root)
        addBRRStems(on: root)
        addBRRLeaves(on: root)
        addBRRBees(on: root)
        addBRRDew(on: root)
        addBRRGrass(on: root)
        addBRRButterfly(on: root)
        addBRRStone(on: root)
        addBRRSoil(on: root)
        addBRRCloth(on: root)
        addBRRBase(on: root)
        addBRRShadow(on: root)
        polishSoftAndalusianTumblerMossCrestMaterials(on: root)
    }

    private static func addBRRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAndalusianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRRStems(on root: SCNNode) {
        if root.childNode(withName: "htBRRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAndalusianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAndalusianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRRBees(on root: SCNNode) {
        if root.childNode(withName: "htBRRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAndalusianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRRDew(on root: SCNNode) {
        if root.childNode(withName: "htBRRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAndalusianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAndalusianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAndalusianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRRStone(on root: SCNNode) {
        if root.childNode(withName: "htBRRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAndalusianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAndalusianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAndalusianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRRBase(on root: SCNNode) {
        if root.childNode(withName: "htBRRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAndalusianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAndalusianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAndalusianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
