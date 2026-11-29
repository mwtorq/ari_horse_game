import SceneKit
import UIKit

/// Soft HT SoftEasybootTrailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEasybootTrailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHLBlooms(on: root)
        addCHLStems(on: root)
        addCHLLeaves(on: root)
        addCHLBees(on: root)
        addCHLDew(on: root)
        addCHLGrass(on: root)
        addCHLButterfly(on: root)
        addCHLStone(on: root)
        addCHLSoil(on: root)
        addCHLCloth(on: root)
        addCHLBase(on: root)
        addCHLShadow(on: root)
        polishSoftEasybootTrailMossCrestMaterials(on: root)
    }

    private static func addCHLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHLBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEasybootTrailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHLStems(on root: SCNNode) {
        if root.childNode(withName: "htCHLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHLStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEasybootTrailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHLLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEasybootTrailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHLBees(on root: SCNNode) {
        if root.childNode(withName: "htCHLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHLBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEasybootTrailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHLDew(on root: SCNNode) {
        if root.childNode(withName: "htCHLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHLDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEasybootTrailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHLGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEasybootTrailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHLButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEasybootTrailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHLStone(on root: SCNNode) {
        if root.childNode(withName: "htCHLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHLStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEasybootTrailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHLSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEasybootTrailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHLCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEasybootTrailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHLBase(on root: SCNNode) {
        if root.childNode(withName: "htCHLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHLBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEasybootTrailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHLShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEasybootTrailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEasybootTrailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
