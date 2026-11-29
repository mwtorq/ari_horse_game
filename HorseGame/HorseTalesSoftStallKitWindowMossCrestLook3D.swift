import SceneKit
import UIKit

/// Soft HT SoftStallKitWindowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitWindowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJOBlooms(on: root)
        addHJOStems(on: root)
        addHJOLeaves(on: root)
        addHJOBees(on: root)
        addHJODew(on: root)
        addHJOGrass(on: root)
        addHJOButterfly(on: root)
        addHJOStone(on: root)
        addHJOSoil(on: root)
        addHJOCloth(on: root)
        addHJOBase(on: root)
        addHJOShadow(on: root)
        polishSoftStallKitWindowMossCrestMaterials(on: root)
    }

    private static func addHJOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitWindowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJOStems(on root: SCNNode) {
        if root.childNode(withName: "htHJOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitWindowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitWindowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJOBees(on root: SCNNode) {
        if root.childNode(withName: "htHJOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitWindowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJODew(on root: SCNNode) {
        if root.childNode(withName: "htHJODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitWindowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitWindowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitWindowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJOStone(on root: SCNNode) {
        if root.childNode(withName: "htHJOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitWindowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallKitWindowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallKitWindowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJOBase(on root: SCNNode) {
        if root.childNode(withName: "htHJOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallKitWindowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallKitWindowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitWindowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
