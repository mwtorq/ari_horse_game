import SceneKit
import UIKit

/// Soft HT SoftEdgeRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJSBlooms(on: root)
        addKJSStems(on: root)
        addKJSLeaves(on: root)
        addKJSBees(on: root)
        addKJSDew(on: root)
        addKJSGrass(on: root)
        addKJSButterfly(on: root)
        addKJSStone(on: root)
        addKJSSoil(on: root)
        addKJSCloth(on: root)
        addKJSBase(on: root)
        addKJSShadow(on: root)
        polishSoftEdgeRedBarnMossCrestMaterials(on: root)
    }

    private static func addKJSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJSStems(on root: SCNNode) {
        if root.childNode(withName: "htKJSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJSBees(on root: SCNNode) {
        if root.childNode(withName: "htKJSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJSDew(on root: SCNNode) {
        if root.childNode(withName: "htKJSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJSGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJSStone(on root: SCNNode) {
        if root.childNode(withName: "htKJSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJSSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEdgeRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJSCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEdgeRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJSBase(on root: SCNNode) {
        if root.childNode(withName: "htKJSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEdgeRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJSShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEdgeRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
