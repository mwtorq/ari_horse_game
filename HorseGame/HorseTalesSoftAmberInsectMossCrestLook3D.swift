import SceneKit
import UIKit

/// Soft HT SoftAmberInsectMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAmberInsectMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEmjBlooms(on: root)
        addEmjStems(on: root)
        addEmjLeaves(on: root)
        addEmjBees(on: root)
        addEmjDew(on: root)
        addEmjGrass(on: root)
        addEmjButterfly(on: root)
        addEmjStone(on: root)
        addEmjSoil(on: root)
        addEmjCloth(on: root)
        addEmjBase(on: root)
        addEmjShadow(on: root)
        polishSoftAmberInsectMossCrestMaterials(on: root)
    }

    private static func addEmjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEmjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmjBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAmberInsectMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmjStems(on root: SCNNode) {
        if root.childNode(withName: "htEmjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmjStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAmberInsectMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEmjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEmjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmjLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAmberInsectMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEmjBees(on root: SCNNode) {
        if root.childNode(withName: "htEmjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmjBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAmberInsectMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmjDew(on root: SCNNode) {
        if root.childNode(withName: "htEmjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmjDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAmberInsectMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEmjGrass(on root: SCNNode) {
        if root.childNode(withName: "htEmjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmjGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAmberInsectMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEmjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEmjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmjButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAmberInsectMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmjStone(on root: SCNNode) {
        if root.childNode(withName: "htEmjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmjStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAmberInsectMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEmjSoil(on root: SCNNode) {
        if root.childNode(withName: "htEmjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmjSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAmberInsectMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmjCloth(on root: SCNNode) {
        if root.childNode(withName: "htEmjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmjCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAmberInsectMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmjBase(on root: SCNNode) {
        if root.childNode(withName: "htEmjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmjBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAmberInsectMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmjShadow(on root: SCNNode) {
        if root.childNode(withName: "htEmjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmjShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAmberInsectMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAmberInsectMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
