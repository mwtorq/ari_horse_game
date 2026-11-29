import SceneKit
import UIKit

/// Soft HT SoftBhutJolokiaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBhutJolokiaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBhjBlooms(on: root)
        addBhjStems(on: root)
        addBhjLeaves(on: root)
        addBhjBees(on: root)
        addBhjDew(on: root)
        addBhjGrass(on: root)
        addBhjButterfly(on: root)
        addBhjStone(on: root)
        addBhjSoil(on: root)
        addBhjCloth(on: root)
        addBhjBase(on: root)
        addBhjShadow(on: root)
        polishSoftBhutJolokiaCrestMaterials(on: root)
    }

    private static func addBhjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBhjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhjBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBhutJolokiaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBhjStems(on root: SCNNode) {
        if root.childNode(withName: "htBhjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhjStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBhutJolokiaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBhjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBhjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhjLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBhutJolokiaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBhjBees(on root: SCNNode) {
        if root.childNode(withName: "htBhjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhjBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBhutJolokiaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBhjDew(on root: SCNNode) {
        if root.childNode(withName: "htBhjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhjDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBhutJolokiaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBhjGrass(on root: SCNNode) {
        if root.childNode(withName: "htBhjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhjGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBhutJolokiaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBhjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBhjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhjButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBhutJolokiaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBhjStone(on root: SCNNode) {
        if root.childNode(withName: "htBhjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhjStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBhutJolokiaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBhjSoil(on root: SCNNode) {
        if root.childNode(withName: "htBhjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhjSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBhutJolokiaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBhjCloth(on root: SCNNode) {
        if root.childNode(withName: "htBhjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhjCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBhutJolokiaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBhjBase(on root: SCNNode) {
        if root.childNode(withName: "htBhjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhjBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBhutJolokiaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBhjShadow(on root: SCNNode) {
        if root.childNode(withName: "htBhjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhjShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBhutJolokiaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBhutJolokiaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
