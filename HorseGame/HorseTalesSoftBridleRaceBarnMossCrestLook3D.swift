import SceneKit
import UIKit

/// Soft HT SoftBridleRaceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleRaceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLCBlooms(on: root)
        addGLCStems(on: root)
        addGLCLeaves(on: root)
        addGLCBees(on: root)
        addGLCDew(on: root)
        addGLCGrass(on: root)
        addGLCButterfly(on: root)
        addGLCStone(on: root)
        addGLCSoil(on: root)
        addGLCCloth(on: root)
        addGLCBase(on: root)
        addGLCShadow(on: root)
        polishSoftBridleRaceBarnMossCrestMaterials(on: root)
    }

    private static func addGLCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleRaceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLCStems(on root: SCNNode) {
        if root.childNode(withName: "htGLCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleRaceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleRaceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLCBees(on root: SCNNode) {
        if root.childNode(withName: "htGLCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleRaceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLCDew(on root: SCNNode) {
        if root.childNode(withName: "htGLCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleRaceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleRaceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleRaceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLCStone(on root: SCNNode) {
        if root.childNode(withName: "htGLCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleRaceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridleRaceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridleRaceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLCBase(on root: SCNNode) {
        if root.childNode(withName: "htGLCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridleRaceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridleRaceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleRaceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
