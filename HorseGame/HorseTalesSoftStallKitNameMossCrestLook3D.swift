import SceneKit
import UIKit

/// Soft HT SoftStallKitNameMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitNameMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJSBlooms(on: root)
        addHJSStems(on: root)
        addHJSLeaves(on: root)
        addHJSBees(on: root)
        addHJSDew(on: root)
        addHJSGrass(on: root)
        addHJSButterfly(on: root)
        addHJSStone(on: root)
        addHJSSoil(on: root)
        addHJSCloth(on: root)
        addHJSBase(on: root)
        addHJSShadow(on: root)
        polishSoftStallKitNameMossCrestMaterials(on: root)
    }

    private static func addHJSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitNameMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJSStems(on root: SCNNode) {
        if root.childNode(withName: "htHJSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitNameMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitNameMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJSBees(on root: SCNNode) {
        if root.childNode(withName: "htHJSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitNameMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJSDew(on root: SCNNode) {
        if root.childNode(withName: "htHJSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitNameMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitNameMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitNameMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJSStone(on root: SCNNode) {
        if root.childNode(withName: "htHJSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitNameMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStallKitNameMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStallKitNameMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJSBase(on root: SCNNode) {
        if root.childNode(withName: "htHJSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStallKitNameMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStallKitNameMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitNameMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
