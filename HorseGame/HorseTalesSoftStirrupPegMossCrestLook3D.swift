import SceneKit
import UIKit

/// Soft HT SoftStirrupPegMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupPegMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXCBlooms(on: root)
        addHXCStems(on: root)
        addHXCLeaves(on: root)
        addHXCBees(on: root)
        addHXCDew(on: root)
        addHXCGrass(on: root)
        addHXCButterfly(on: root)
        addHXCStone(on: root)
        addHXCSoil(on: root)
        addHXCCloth(on: root)
        addHXCBase(on: root)
        addHXCShadow(on: root)
        polishSoftStirrupPegMossCrestMaterials(on: root)
    }

    private static func addHXCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupPegMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXCStems(on root: SCNNode) {
        if root.childNode(withName: "htHXCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupPegMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupPegMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXCBees(on root: SCNNode) {
        if root.childNode(withName: "htHXCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupPegMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXCDew(on root: SCNNode) {
        if root.childNode(withName: "htHXCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupPegMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupPegMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupPegMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXCStone(on root: SCNNode) {
        if root.childNode(withName: "htHXCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupPegMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupPegMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupPegMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXCBase(on root: SCNNode) {
        if root.childNode(withName: "htHXCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupPegMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStirrupPegMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupPegMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
