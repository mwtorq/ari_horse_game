import SceneKit
import UIKit

/// Soft HT SoftBlewitCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlewitCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBlyBlooms(on: root)
        addBlyStems(on: root)
        addBlyLeaves(on: root)
        addBlyBees(on: root)
        addBlyDew(on: root)
        addBlyGrass(on: root)
        addBlyButterfly(on: root)
        addBlyStone(on: root)
        addBlySoil(on: root)
        addBlyCloth(on: root)
        addBlyBase(on: root)
        addBlyShadow(on: root)
        polishSoftBlewitCrestMaterials(on: root)
    }

    private static func addBlyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBlyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlyBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlewitCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlyStems(on root: SCNNode) {
        if root.childNode(withName: "htBlyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlyStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlewitCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBlyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlyLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlewitCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBlyBees(on root: SCNNode) {
        if root.childNode(withName: "htBlyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlyBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlewitCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlyDew(on root: SCNNode) {
        if root.childNode(withName: "htBlyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlyDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlewitCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBlyGrass(on root: SCNNode) {
        if root.childNode(withName: "htBlyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlyGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlewitCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBlyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBlyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlyButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlewitCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlyStone(on root: SCNNode) {
        if root.childNode(withName: "htBlyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlyStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlewitCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlySoil(on root: SCNNode) {
        if root.childNode(withName: "htBlySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlySoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlewitCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlyCloth(on root: SCNNode) {
        if root.childNode(withName: "htBlyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlyCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlewitCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlyBase(on root: SCNNode) {
        if root.childNode(withName: "htBlyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlyBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlewitCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlyShadow(on root: SCNNode) {
        if root.childNode(withName: "htBlyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlyShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBlewitCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlewitCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
