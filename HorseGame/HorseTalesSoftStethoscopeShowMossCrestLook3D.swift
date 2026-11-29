import SceneKit
import UIKit

/// Soft HT SoftStethoscopeShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStethoscopeShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBCBlooms(on: root)
        addGBCStems(on: root)
        addGBCLeaves(on: root)
        addGBCBees(on: root)
        addGBCDew(on: root)
        addGBCGrass(on: root)
        addGBCButterfly(on: root)
        addGBCStone(on: root)
        addGBCSoil(on: root)
        addGBCCloth(on: root)
        addGBCBase(on: root)
        addGBCShadow(on: root)
        polishSoftStethoscopeShowMossCrestMaterials(on: root)
    }

    private static func addGBCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStethoscopeShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBCStems(on root: SCNNode) {
        if root.childNode(withName: "htGBCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStethoscopeShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStethoscopeShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBCBees(on root: SCNNode) {
        if root.childNode(withName: "htGBCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStethoscopeShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBCDew(on root: SCNNode) {
        if root.childNode(withName: "htGBCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStethoscopeShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStethoscopeShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStethoscopeShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBCStone(on root: SCNNode) {
        if root.childNode(withName: "htGBCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStethoscopeShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStethoscopeShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStethoscopeShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBCBase(on root: SCNNode) {
        if root.childNode(withName: "htGBCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStethoscopeShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStethoscopeShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStethoscopeShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
