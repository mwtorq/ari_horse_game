import SceneKit
import UIKit

/// Soft HT SoftOchrolechiaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOchrolechiaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXgwBlooms(on: root)
        addXgwStems(on: root)
        addXgwLeaves(on: root)
        addXgwBees(on: root)
        addXgwDew(on: root)
        addXgwGrass(on: root)
        addXgwButterfly(on: root)
        addXgwStone(on: root)
        addXgwSoil(on: root)
        addXgwCloth(on: root)
        addXgwBase(on: root)
        addXgwShadow(on: root)
        polishSoftOchrolechiaCrestMaterials(on: root)
    }

    private static func addXgwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXgwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXgwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softOchrolechiaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXgwStems(on root: SCNNode) {
        if root.childNode(withName: "htXgwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXgwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softOchrolechiaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXgwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXgwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXgwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softOchrolechiaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXgwBees(on root: SCNNode) {
        if root.childNode(withName: "htXgwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXgwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softOchrolechiaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXgwDew(on root: SCNNode) {
        if root.childNode(withName: "htXgwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXgwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softOchrolechiaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXgwGrass(on root: SCNNode) {
        if root.childNode(withName: "htXgwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXgwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softOchrolechiaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXgwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXgwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXgwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softOchrolechiaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXgwStone(on root: SCNNode) {
        if root.childNode(withName: "htXgwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXgwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softOchrolechiaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXgwSoil(on root: SCNNode) {
        if root.childNode(withName: "htXgwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXgwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOchrolechiaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXgwCloth(on root: SCNNode) {
        if root.childNode(withName: "htXgwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXgwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOchrolechiaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXgwBase(on root: SCNNode) {
        if root.childNode(withName: "htXgwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXgwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOchrolechiaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXgwShadow(on root: SCNNode) {
        if root.childNode(withName: "htXgwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXgwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOchrolechiaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOchrolechiaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
