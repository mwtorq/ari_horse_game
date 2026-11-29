import SceneKit
import UIKit

/// Soft HT SoftPassionfruitRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPassionfruitRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMCBlooms(on: root)
        addAMCStems(on: root)
        addAMCLeaves(on: root)
        addAMCBees(on: root)
        addAMCDew(on: root)
        addAMCGrass(on: root)
        addAMCButterfly(on: root)
        addAMCStone(on: root)
        addAMCSoil(on: root)
        addAMCCloth(on: root)
        addAMCBase(on: root)
        addAMCShadow(on: root)
        polishSoftPassionfruitRowMossCrestMaterials(on: root)
    }

    private static func addAMCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPassionfruitRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMCStems(on root: SCNNode) {
        if root.childNode(withName: "htAMCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPassionfruitRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPassionfruitRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMCBees(on root: SCNNode) {
        if root.childNode(withName: "htAMCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPassionfruitRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMCDew(on root: SCNNode) {
        if root.childNode(withName: "htAMCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPassionfruitRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMCGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPassionfruitRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPassionfruitRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMCStone(on root: SCNNode) {
        if root.childNode(withName: "htAMCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPassionfruitRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMCSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPassionfruitRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMCCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPassionfruitRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMCBase(on root: SCNNode) {
        if root.childNode(withName: "htAMCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPassionfruitRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMCShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPassionfruitRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPassionfruitRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
