import SceneKit
import UIKit

/// Soft HT SoftRacingPlateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRacingPlateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLFBlooms(on: root)
        addGLFStems(on: root)
        addGLFLeaves(on: root)
        addGLFBees(on: root)
        addGLFDew(on: root)
        addGLFGrass(on: root)
        addGLFButterfly(on: root)
        addGLFStone(on: root)
        addGLFSoil(on: root)
        addGLFCloth(on: root)
        addGLFBase(on: root)
        addGLFShadow(on: root)
        polishSoftRacingPlateBarnMossCrestMaterials(on: root)
    }

    private static func addGLFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRacingPlateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLFStems(on root: SCNNode) {
        if root.childNode(withName: "htGLFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRacingPlateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRacingPlateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLFBees(on root: SCNNode) {
        if root.childNode(withName: "htGLFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRacingPlateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLFDew(on root: SCNNode) {
        if root.childNode(withName: "htGLFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRacingPlateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRacingPlateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRacingPlateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLFStone(on root: SCNNode) {
        if root.childNode(withName: "htGLFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRacingPlateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRacingPlateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRacingPlateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLFBase(on root: SCNNode) {
        if root.childNode(withName: "htGLFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRacingPlateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRacingPlateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRacingPlateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
