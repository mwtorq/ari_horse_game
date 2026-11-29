import SceneKit
import UIKit

/// Soft HT SoftQuarterSheetShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuarterSheetShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTPBlooms(on: root)
        addFTPStems(on: root)
        addFTPLeaves(on: root)
        addFTPBees(on: root)
        addFTPDew(on: root)
        addFTPGrass(on: root)
        addFTPButterfly(on: root)
        addFTPStone(on: root)
        addFTPSoil(on: root)
        addFTPCloth(on: root)
        addFTPBase(on: root)
        addFTPShadow(on: root)
        polishSoftQuarterSheetShowMossCrestMaterials(on: root)
    }

    private static func addFTPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuarterSheetShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTPStems(on root: SCNNode) {
        if root.childNode(withName: "htFTPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuarterSheetShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuarterSheetShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTPBees(on root: SCNNode) {
        if root.childNode(withName: "htFTPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuarterSheetShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTPDew(on root: SCNNode) {
        if root.childNode(withName: "htFTPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuarterSheetShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuarterSheetShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuarterSheetShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTPStone(on root: SCNNode) {
        if root.childNode(withName: "htFTPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuarterSheetShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softQuarterSheetShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softQuarterSheetShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTPBase(on root: SCNNode) {
        if root.childNode(withName: "htFTPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softQuarterSheetShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softQuarterSheetShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuarterSheetShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
