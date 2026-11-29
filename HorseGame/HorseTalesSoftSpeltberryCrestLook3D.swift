import SceneKit
import UIKit

/// Soft HT SoftSpeltberryCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpeltberryCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKiiBlooms(on: root)
        addKiiStems(on: root)
        addKiiLeaves(on: root)
        addKiiBees(on: root)
        addKiiDew(on: root)
        addKiiGrass(on: root)
        addKiiButterfly(on: root)
        addKiiStone(on: root)
        addKiiSoil(on: root)
        addKiiCloth(on: root)
        addKiiBase(on: root)
        addKiiShadow(on: root)
        polishSoftSpeltberryCrestMaterials(on: root)
    }

    private static func addKiiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKiiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpeltberryCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKiiStems(on root: SCNNode) {
        if root.childNode(withName: "htKiiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpeltberryCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKiiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKiiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpeltberryCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKiiBees(on root: SCNNode) {
        if root.childNode(withName: "htKiiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpeltberryCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKiiDew(on root: SCNNode) {
        if root.childNode(withName: "htKiiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpeltberryCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKiiGrass(on root: SCNNode) {
        if root.childNode(withName: "htKiiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpeltberryCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKiiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKiiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpeltberryCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKiiStone(on root: SCNNode) {
        if root.childNode(withName: "htKiiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpeltberryCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKiiSoil(on root: SCNNode) {
        if root.childNode(withName: "htKiiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpeltberryCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKiiCloth(on root: SCNNode) {
        if root.childNode(withName: "htKiiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpeltberryCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKiiBase(on root: SCNNode) {
        if root.childNode(withName: "htKiiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpeltberryCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKiiShadow(on root: SCNNode) {
        if root.childNode(withName: "htKiiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKiiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpeltberryCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpeltberryCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
