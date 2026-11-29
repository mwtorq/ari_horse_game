import SceneKit
import UIKit

/// Soft HT SoftMagneticBootShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMagneticBootShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGAFBlooms(on: root)
        addGAFStems(on: root)
        addGAFLeaves(on: root)
        addGAFBees(on: root)
        addGAFDew(on: root)
        addGAFGrass(on: root)
        addGAFButterfly(on: root)
        addGAFStone(on: root)
        addGAFSoil(on: root)
        addGAFCloth(on: root)
        addGAFBase(on: root)
        addGAFShadow(on: root)
        polishSoftMagneticBootShowMossCrestMaterials(on: root)
    }

    private static func addGAFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGAFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMagneticBootShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAFStems(on root: SCNNode) {
        if root.childNode(withName: "htGAFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMagneticBootShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGAFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMagneticBootShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGAFBees(on root: SCNNode) {
        if root.childNode(withName: "htGAFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMagneticBootShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAFDew(on root: SCNNode) {
        if root.childNode(withName: "htGAFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMagneticBootShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGAFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGAFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMagneticBootShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGAFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGAFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMagneticBootShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAFStone(on root: SCNNode) {
        if root.childNode(withName: "htGAFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMagneticBootShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGAFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMagneticBootShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGAFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMagneticBootShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAFBase(on root: SCNNode) {
        if root.childNode(withName: "htGAFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMagneticBootShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGAFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMagneticBootShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMagneticBootShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
