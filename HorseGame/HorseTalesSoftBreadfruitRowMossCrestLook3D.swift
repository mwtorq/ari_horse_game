import SceneKit
import UIKit

/// Soft HT SoftBreadfruitRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreadfruitRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMVBlooms(on: root)
        addAMVStems(on: root)
        addAMVLeaves(on: root)
        addAMVBees(on: root)
        addAMVDew(on: root)
        addAMVGrass(on: root)
        addAMVButterfly(on: root)
        addAMVStone(on: root)
        addAMVSoil(on: root)
        addAMVCloth(on: root)
        addAMVBase(on: root)
        addAMVShadow(on: root)
        polishSoftBreadfruitRowMossCrestMaterials(on: root)
    }

    private static func addAMVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMVBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreadfruitRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMVStems(on root: SCNNode) {
        if root.childNode(withName: "htAMVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMVStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreadfruitRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMVLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreadfruitRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMVBees(on root: SCNNode) {
        if root.childNode(withName: "htAMVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMVBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreadfruitRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMVDew(on root: SCNNode) {
        if root.childNode(withName: "htAMVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMVDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreadfruitRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMVGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMVGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreadfruitRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMVButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreadfruitRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMVStone(on root: SCNNode) {
        if root.childNode(withName: "htAMVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMVStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreadfruitRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMVSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMVSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreadfruitRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMVCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMVCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreadfruitRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMVBase(on root: SCNNode) {
        if root.childNode(withName: "htAMVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMVBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreadfruitRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMVShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMVShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBreadfruitRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreadfruitRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
