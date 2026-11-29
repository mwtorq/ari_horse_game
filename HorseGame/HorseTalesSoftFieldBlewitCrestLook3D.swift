import SceneKit
import UIKit

/// Soft HT SoftFieldBlewitCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFieldBlewitCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKccBlooms(on: root)
        addKccStems(on: root)
        addKccLeaves(on: root)
        addKccBees(on: root)
        addKccDew(on: root)
        addKccGrass(on: root)
        addKccButterfly(on: root)
        addKccStone(on: root)
        addKccSoil(on: root)
        addKccCloth(on: root)
        addKccBase(on: root)
        addKccShadow(on: root)
        polishSoftFieldBlewitCrestMaterials(on: root)
    }

    private static func addKccBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKccBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKccBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFieldBlewitCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKccStems(on root: SCNNode) {
        if root.childNode(withName: "htKccStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKccStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFieldBlewitCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKccLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKccLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKccLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFieldBlewitCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKccBees(on root: SCNNode) {
        if root.childNode(withName: "htKccBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKccBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFieldBlewitCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKccDew(on root: SCNNode) {
        if root.childNode(withName: "htKccDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKccDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFieldBlewitCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKccGrass(on root: SCNNode) {
        if root.childNode(withName: "htKccGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKccGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFieldBlewitCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKccButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKccButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKccButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFieldBlewitCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKccStone(on root: SCNNode) {
        if root.childNode(withName: "htKccStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKccStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFieldBlewitCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKccSoil(on root: SCNNode) {
        if root.childNode(withName: "htKccSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKccSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFieldBlewitCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKccCloth(on root: SCNNode) {
        if root.childNode(withName: "htKccCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKccCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFieldBlewitCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKccBase(on root: SCNNode) {
        if root.childNode(withName: "htKccBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKccBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFieldBlewitCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKccShadow(on root: SCNNode) {
        if root.childNode(withName: "htKccShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKccShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFieldBlewitCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFieldBlewitCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
