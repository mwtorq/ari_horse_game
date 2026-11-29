import SceneKit
import UIKit

/// Soft HT SoftDrivingHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrivingHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDRBlooms(on: root)
        addCDRStems(on: root)
        addCDRLeaves(on: root)
        addCDRBees(on: root)
        addCDRDew(on: root)
        addCDRGrass(on: root)
        addCDRButterfly(on: root)
        addCDRStone(on: root)
        addCDRSoil(on: root)
        addCDRCloth(on: root)
        addCDRBase(on: root)
        addCDRShadow(on: root)
        polishSoftDrivingHammerMossCrestMaterials(on: root)
    }

    private static func addCDRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDRBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrivingHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDRStems(on root: SCNNode) {
        if root.childNode(withName: "htCDRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDRStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrivingHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDRLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrivingHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDRBees(on root: SCNNode) {
        if root.childNode(withName: "htCDRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDRBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrivingHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDRDew(on root: SCNNode) {
        if root.childNode(withName: "htCDRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDRDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrivingHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDRGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrivingHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDRButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrivingHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDRStone(on root: SCNNode) {
        if root.childNode(withName: "htCDRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDRStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrivingHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDRSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDrivingHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDRCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDrivingHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDRBase(on root: SCNNode) {
        if root.childNode(withName: "htCDRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDRBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDrivingHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDRShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDrivingHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrivingHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
