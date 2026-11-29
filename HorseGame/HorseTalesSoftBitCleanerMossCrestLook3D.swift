import SceneKit
import UIKit

/// Soft HT SoftBitCleanerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitCleanerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFIBlooms(on: root)
        addBFIStems(on: root)
        addBFILeaves(on: root)
        addBFIBees(on: root)
        addBFIDew(on: root)
        addBFIGrass(on: root)
        addBFIButterfly(on: root)
        addBFIStone(on: root)
        addBFISoil(on: root)
        addBFICloth(on: root)
        addBFIBase(on: root)
        addBFIShadow(on: root)
        polishSoftBitCleanerMossCrestMaterials(on: root)
    }

    private static func addBFIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitCleanerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFIStems(on root: SCNNode) {
        if root.childNode(withName: "htBFIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitCleanerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitCleanerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFIBees(on root: SCNNode) {
        if root.childNode(withName: "htBFIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitCleanerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFIDew(on root: SCNNode) {
        if root.childNode(withName: "htBFIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitCleanerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitCleanerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitCleanerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFIStone(on root: SCNNode) {
        if root.childNode(withName: "htBFIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitCleanerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFISoil(on root: SCNNode) {
        if root.childNode(withName: "htBFISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitCleanerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFICloth(on root: SCNNode) {
        if root.childNode(withName: "htBFICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitCleanerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFIBase(on root: SCNNode) {
        if root.childNode(withName: "htBFIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitCleanerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitCleanerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitCleanerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
