import SceneKit
import UIKit

/// Soft HT SoftBuckwheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckwheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBkwBlooms(on: root)
        addBkwStems(on: root)
        addBkwLeaves(on: root)
        addBkwBees(on: root)
        addBkwDew(on: root)
        addBkwGrass(on: root)
        addBkwButterfly(on: root)
        addBkwStone(on: root)
        addBkwSoil(on: root)
        addBkwCloth(on: root)
        addBkwBase(on: root)
        addBkwShadow(on: root)
        polishSoftBuckwheatCrestMaterials(on: root)
    }

    private static func addBkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckwheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBkwStems(on root: SCNNode) {
        if root.childNode(withName: "htBkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckwheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckwheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBkwBees(on root: SCNNode) {
        if root.childNode(withName: "htBkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckwheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBkwDew(on root: SCNNode) {
        if root.childNode(withName: "htBkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckwheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htBkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckwheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckwheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBkwStone(on root: SCNNode) {
        if root.childNode(withName: "htBkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckwheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htBkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckwheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htBkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckwheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBkwBase(on root: SCNNode) {
        if root.childNode(withName: "htBkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckwheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htBkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBuckwheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckwheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
