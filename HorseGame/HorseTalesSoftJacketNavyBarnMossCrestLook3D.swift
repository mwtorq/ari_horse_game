import SceneKit
import UIKit

/// Soft HT SoftJacketNavyBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketNavyBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJSBlooms(on: root)
        addIJSStems(on: root)
        addIJSLeaves(on: root)
        addIJSBees(on: root)
        addIJSDew(on: root)
        addIJSGrass(on: root)
        addIJSButterfly(on: root)
        addIJSStone(on: root)
        addIJSSoil(on: root)
        addIJSCloth(on: root)
        addIJSBase(on: root)
        addIJSShadow(on: root)
        polishSoftJacketNavyBarnMossCrestMaterials(on: root)
    }

    private static func addIJSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketNavyBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJSStems(on root: SCNNode) {
        if root.childNode(withName: "htIJSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketNavyBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketNavyBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJSBees(on root: SCNNode) {
        if root.childNode(withName: "htIJSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketNavyBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJSDew(on root: SCNNode) {
        if root.childNode(withName: "htIJSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketNavyBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJSGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketNavyBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketNavyBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJSStone(on root: SCNNode) {
        if root.childNode(withName: "htIJSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketNavyBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJSSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJacketNavyBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJSCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJacketNavyBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJSBase(on root: SCNNode) {
        if root.childNode(withName: "htIJSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJacketNavyBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJSShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJacketNavyBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketNavyBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
